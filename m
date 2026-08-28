From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warp-terminal: 0.2026.09.09.08.26.stable_02 -> 0.2026.09.16.08.27.stable_02
Date: Fri, 28 Aug 2026 18:52:52 +0000
Message-ID: <557470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557470
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update warp-terminal to the latest stable release, bumping `versions.json` for all three platforms (linux_x86_64, linux_aarch64, darwin). Versions and hashes were obtained by resolving `https://app.warp.dev/download?package=<pkg>` redirects, same approach as the package's own `update.sh`.

Also updates `meta.license`: Warp open-sourced its terminal client on 2026-04-28 under a dual license — MIT for the UI framework crates, AGPL-3.0-only for the rest (see [warpdotdev/warp](https://github.com/warpdotdev/warp)'s `Cargo.toml`, `LICENSE-MIT`, `LICENSE-AGPL`). Replaces `lib.licenses.unfree` with `[ mit agpl3Only ]` accordingly.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [ ] (Module updates) Added a release notes entry if the change is significant
- [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## AI disclosure

This PR was prepared with the assistance of Claude Code (Claude Sonnet 5). All changes were reviewed and are understood by me before submission. See the `Assisted-by:` trailer on the commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557470
base-commit: 9395be2d343d2ff95181c502b71a8bc029f2a5ad
