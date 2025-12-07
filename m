From: "sharifmdathar" <sharifmdathar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] helium-browser: init at 0.7.1.1
Date: Sun, 07 Dec 2025 13:02:50 +0000
Message-ID: <468671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468671
X-GitHub-Login: sharifmdathar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds Helium Browser, a privacy-focused web browser built on Chromium. Helium Browser is designed to provide "Internet without interruptions" with a focus on user privacy and minimal distractions.

**Homepage:** https://github.com/imputnet/helium-linux
**Source:** AppImage release from https://github.com/imputnet/helium-linux/releases

## Changes

- Added `helium-browser` package at `pkgs/applications/networking/browsers/helium-browser/default.nix`
- Added package to `pkgs/top-level/all-packages.nix`
- Added maintainer entry for `sharifmdathar` to `maintainers/maintainer-list.nix`

## Package Details

- **Version:** 0.7.1.1
- **License:** GPL-3.0 (confirmed from repository LICENSE file)
- **Platform:** x86_64-linux
- **Packaging method:** AppImage wrapped with `appimageTools.wrapType2`

## Things done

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

- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Verified: `./result/bin/helium-browser --version` returns `Helium 0.7.1.1 (Chromium 143.0.7499.40)`

- Nixpkgs Release Notes

  - [ ] Package update: when the change is major or breaking.

- NixOS Release Notes

  - [ ] Module addition: when adding a new NixOS module.

  - [ ] Module update: when the change is significant.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/

[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468671
base-commit: 717b3eb1df9e8224e8ef42c7ed36435717fdec76
