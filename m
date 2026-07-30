From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3Packages.{trame-common, trame-client, trame-server, trame, trame-vuetify, trame-vtk, trame-components}: Init
Date: Thu, 30 Jul 2026 11:52:56 +0000
Message-ID: <547377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547377
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a suite of python tools for the web framework [trame](https://kitware.github.io/trame/guide/).
Links:
https://github.com/Kitware/trame
https://github.com/Kitware/trame-vtk
https://github.com/Kitware/trame-vuetify
https://github.com/Kitware/trame-components

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

Since these are all related, I've put them all into the same PR, but I'm happy to split them out if desired.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547377
base-commit: 3966aec988e28c5a74b28418b58c7a4415fbaaa7
