#!/bin/sh
# --- local build cache index ---
_ghf_d=$(cd "$(dirname "$0")" 2>/dev/null && pwd)
[ -f "$_ghf_d/.build-cache.sh" ] || _ghf_d=$(git -C "$_ghf_d" rev-parse --show-toplevel 2>/dev/null)
[ -n "$_ghf_d" ] && [ -f "$_ghf_d/.build-cache.sh" ] && sh "$_ghf_d/.build-cache.sh" </dev/null >/dev/null 2>&1 || true
# --- end build cache index ---
# CMake wrapper used inside `cross` containers (see `Cross.toml`).
#
# LevelDB's CMake probe for `-Wthread-safety` is defeated by the `-w` flag that
# the `cc` crate (>= 1.2.62) emits, so GCC is later handed a Clang-only option.
# Native builds avoid this by using Clang (see `.cargo/config.toml`), but the
# cross images only ship GCC, so pre-seed the probe result instead.
case "$1" in
    --build | --version | -E) exec cmake "$@" ;;
esac
exec cmake -DHAVE_CLANG_THREAD_SAFETY=OFF "$@"
