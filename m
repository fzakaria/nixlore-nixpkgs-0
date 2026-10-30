From: "dfjay" <dfjay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zulu{8,11,17,21,25,27}: update, add updateScript
Date: Fri, 30 Oct 2026 15:37:32 +0000
Message-ID: <581020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581020
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://docs.azul.com/core/release/october-2026/release-notes
https://docs.azul.com/core/release/october-2026-respin/release-notes
https://docs.azul.com/core/release/august-2026/release-notes (JavaFX)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (java/javac/jar/jshell).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581020
base-commit: 354fac4dc6ff113f8cd019c73aa344050c3271c7
