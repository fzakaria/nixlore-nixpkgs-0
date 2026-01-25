From: "raffaelschneider" <raffaelschneider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: hx (Haskell toolchain CLI)
Date: Sun, 25 Jan 2026 07:21:40 +0000
Message-ID: <483568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483568
X-GitHub-Login: raffaelschneider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Package request

**Name:** hx
**Homepage:** https://github.com/raskell-io/hx
**License:** MIT

## Description

hx is a CLI for Haskell that wraps ghc/cabal/ghcup into something less painful. Fast, opinionated, batteries-included.

## Why

The Haskell + Nix overlap is significant. Having hx in nixpkgs would make it easier for Nix users to try it out.

## Notes

- Pre-built binaries available for x86_64/aarch64 linux and darwin
- Can also be built from source (Rust)
- Draft package.nix available at: https://github.com/raskell-io/hx/blob/main/contrib/nix/package.nix
- Flake available: `nix run github:raskell-io/hx`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483568
