From: "tom-xs" <tom-xs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] appium: init at 3.3.0
Date: Fri, 13 Mar 2026 05:17:08 +0000
Message-ID: <499472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499472
X-GitHub-Login: tom-xs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `appium` 3.3.0: a cross-platform CLI tool for automating native,
hybrid, and mobile web apps on Android, iOS, macOS, and Windows.
Uses the W3C WebDriver protocol.

https://appium.io

## Please note
- The npm tarball does not ship a `package-lock.json`. The upstream repo is a monorepo; its workspace lock file is incompatible with the  standalone package. A clean lock file was generated from the published via `npm install --package-lock-only --ignore-scripts` and committed alongside the derivation under `pkgs/by-name/ap/appium/`.

## Things done
- [x] updated  `maintainers/maintainer-list.nix`
- [x] Tested via `nix-build -A appium`
- [x] Tested the build on `x86_64-linux`
- [ ] Tested cross-compilation — not tested
- [x] `appium --version` returns `3.2.2`
- [x] `appium driver list` executes correctly
- [x] Code formatted with `nixfmt-rfc-style`

##### 
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499472
base-commit: c39a18d382c7806cc82a0117791119e460bcad71
