From: "mbwilding" <mbwilding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] typescript-go: update buildGoModule from 125 to 126, 0-unstable-2026-02-11 -> 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 07:17:46 +0000
Message-ID: <501241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501241
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated typescript-go to a newer commit and tested. [2026-02-11 -> 2026-03-19]
Had to bump the buildGoModule for the build to work as the minimum version required was bumped on their side.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501241
base-commit: 65c3df51c253e67911a2952948b69dfebfad17bc
