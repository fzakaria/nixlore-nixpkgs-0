From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libodfgen: 0.1.7 -> 0.1.8, enable unit tests
Date: Fri, 15 May 2026 15:33:12 +0000
Message-ID: <520525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520525
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libodfgen 0.1.8 was released in 2021 but apparently the pkg was never updated. I removed some unneeded dependencies.

Slightly peripheral to this PR: `git grep libodfgen` finds a number of cases where sources of libodfgen-0.1.8 are pulled directly in different other pkgs, but they seem to be generated or somehow specially curated.
* https://github.com/NixOS/nixpkgs/blob/44a22586fcf153ae08a651efecec9bb6af4af493/pkgs/applications/office/libreoffice/src-collabora-coda/deps.nix#L843
* https://github.com/NixOS/nixpkgs/blob/44a22586fcf153ae08a651efecec9bb6af4af493/pkgs/applications/office/libreoffice/src-collabora/deps.nix#L843
* https://github.com/NixOS/nixpkgs/blob/44a22586fcf153ae08a651efecec9bb6af4af493/pkgs/applications/office/libreoffice/src-fresh/deps.nix#L773
* https://github.com/NixOS/nixpkgs/blob/44a22586fcf153ae08a651efecec9bb6af4af493/pkgs/applications/office/libreoffice/src-still/deps.nix#L766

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520525`
Commit: `b3f689e38b764bd2b4d452abb2811d135480217e`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

- collabora-desktop
- collabora-online
- convertx
- gotenberg
- gotenberg.hyphen
- kdePackages.calligra
- kdePackages.calligra.debug
- kdePackages.calligra.dev
- kdePackages.calligra.devtools
- libodfgen
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-still-unwrapped
- libreoffice-still-unwrapped
- lomiri.lomiri-docviewer-app
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- unoconv

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520525
base-commit: 44a22586fcf153ae08a651efecec9bb6af4af493
