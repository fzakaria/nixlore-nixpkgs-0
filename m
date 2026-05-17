From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pdf-parser: 0.7.10 -> 0.7.14
Date: Sun, 17 May 2026 15:41:40 +0000
Message-ID: <521280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521280
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the maintainer of this package hasn't been to active lately in nixpkgs, so I added myself!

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

## `nixpkgs-review` result for [#521280](https://github.com/NixOS/nixpkgs/pull/521280)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521280`
Commit: [`4a75b2d96e91b6c8864d96ad364d68656c81cf13`](https://github.com/NixOS/nixpkgs/commit/4a75b2d96e91b6c8864d96ad364d68656c81cf13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a75b2d96e91b6c8864d96ad364d68656c81cf13..pull/521280/head))
Merge: [`f4d90d1d091e08f29e3a5099692abe935c2b9924`](https://github.com/NixOS/nixpkgs/commit/f4d90d1d091e08f29e3a5099692abe935c2b9924)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/25995867329

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdf-parser

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pdf-parser

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pdf-parser

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pdf-parser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521280
base-commit: 1ce93f0ce20fbc771a719e7286c840c99958c9a0
