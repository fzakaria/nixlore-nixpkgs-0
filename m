From: "kenis1108" <kenis1108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] snipaste: 2.10.8 -> 2.11.3, add macOS support
Date: Sun, 21 Jun 2026 04:23:08 +0000
Message-ID: <533819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533819
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update `snipaste` from `2.10.8` to `2.11.3`.

This also adds Darwin support for `snipaste` by packaging the upstream DMG on `x86_64-darwin` and `aarch64-darwin`, while keeping the existing AppImage-based Linux packaging for `x86_64-linux`.

The source definitions are moved into `sources.nix` so the package can track per-platform upstream artifacts and hashes. The update script is adjusted to fetch both Linux and macOS versions from upstream metadata and regenerate `sources.nix`.

Changelog: https://docs.snipaste.com/changelog

Notable upstream changes since `2.10.8` include OCR/text extraction improvements, new command-line options, HDR color correction support, KDE Plasma clipboard compatibility fixes, and other bug fixes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533819
base-commit: 07fa19ba57a60e0de43e38025940da01085c309f
