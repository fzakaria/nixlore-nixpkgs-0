From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorgxrdp: 0.10.4 -> 0.10.5, xrdp: 0.10.4.1 -> 0.10.6
Date: Sun, 19 Apr 2026 01:53:09 +0000
Message-ID: <511287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511287
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xorgxrdp release: https://github.com/neutrinolabs/xorgxrdp/releases/tag/v0.10.5 ([diff](https://github.com/neutrinolabs/xorgxrdp/compare/v0.10.4...v0.10.5))
xrdp release: https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6 (includes fixes for 8 CVEs (including one rated 8.8); [diff](https://github.com/neutrinolabs/xrdp/compare/v0.10.4.1...v0.10.6))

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

## `nixpkgs-review` result for [#511287](https://github.com/NixOS/nixpkgs/pull/511287)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511287`
Commit: [`ee7720b24b366708a25f022695daa0b995546a89`](https://github.com/NixOS/nixpkgs/commit/ee7720b24b366708a25f022695daa0b995546a89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee7720b24b366708a25f022695daa0b995546a89..pull/511287/head))
Merge: [`976e0e16384544f5743794f5fc33993ed6104368`](https://github.com/NixOS/nixpkgs/commit/976e0e16384544f5743794f5fc33993ed6104368)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/24618539118

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xrdp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xrdp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511287
base-commit: 742948d2864f3ec815e82e874437e4ef58c15c7c
