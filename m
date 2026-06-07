From: "brokenglasszero" <brokenglasszero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libretro.px68k: init at 0-unstable-2026-04-20
Date: Sun, 07 Jun 2026 13:33:57 +0000
Message-ID: <529133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529133
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the px68k core to libretro for emulation of Sharp X68000 in RetroArch.

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529133
base-commit: 29bd26b0f1c4db3e02e758bec8c9635fde7f7965
