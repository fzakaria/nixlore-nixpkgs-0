From: "NonsensicalNickname" <NonsensicalNickname@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xroar: init at 1.13.0.dev-unstable-2026-08-07
Date: Thu, 13 Aug 2026 14:35:32 +0000
Message-ID: <552319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552319
X-GitHub-Login: NonsensicalNickname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added xroar at version 1.13.0.dev-unstable-2026-08-07. [XRoar](https://www.6809.org.uk/xroar/) is an emulator for the Dragon32/64, Tandy CoCo, and others.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552319
base-commit: 19e57a9b881cca44dff04970d89ad320366dff7e
