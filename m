From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] h3_4: 4.3.0 -> 4.4.1, python3Packages.h3: 4.4.1 -> 4.4.2
Date: Mon, 23 Feb 2026 16:51:34 +0000
Message-ID: <493392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493392
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uber/h3/blob/refs/tags/v4.4.1/CHANGELOG.md
https://github.com/uber/h3/compare/refs/tags/v4.3.0...refs/tags/v4.4.1

https://github.com/uber/h3-py/compare/refs/tags/v4.4.1...refs/tags/v4.4.2
https://github.com/uber/h3-py/blob/refs/tags/v4.4.2/CHANGELOG.md

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `b4ab47cf34117854e4b0370bff441c9aff3b0b02`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- h3_4
- h3_4.dev
- postgresql14Packages.h3-pg
- postgresql15Packages.h3-pg
- postgresql16Packages.h3-pg
- postgresql17Packages.h3-pg
- postgresql18Packages.h3-pg
- python313Packages.h3
- python313Packages.h3.dist
- python313Packages.timezonefinder
- python313Packages.timezonefinder.dist
- python314Packages.h3
- python314Packages.h3.dist
- python314Packages.timezonefinder
- python314Packages.timezonefinder.dist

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
GitHub: https://github.com/NixOS/nixpkgs/pull/493392
base-commit: 81c2a3c57478219f38d7d681de13e6428d10f868
