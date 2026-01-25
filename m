From: "raffaelschneider" <raffaelschneider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hx: init at 0.4.2
Date: Sun, 25 Jan 2026 15:48:27 +0000
Message-ID: <483671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483671
X-GitHub-Login: raffaelschneider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [hx](https://hx.raskell.io), a fast, opinionated Haskell toolchain CLI written in Rust.

hx wraps ghc/cabal/ghcup into a unified, user-friendly interface providing:
- Toolchain management (automatic GHC installation and version switching)
- Project initialization with sane defaults
- Building, testing, running with excellent error messages
- Formatting (fourmolu) and linting (hlint)
- Diagnostics via `hx doctor`
- Deterministic builds with TOML lockfiles

## Things done

- [x] Built on my local machine with `nix-build -A hx`
- [ ] Tested via one or more NixOS test(s) if existing and applicable
- [ ] Tested compilation of all packages that depend on this change using `nix-build -A nixosTests.XXX`
- [x] Tested execution of all binary files (including scripts and desktop files)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483671
base-commit: 9a5eb95d33d5515a909317df38434143cf9e4ac3
