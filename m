From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskopen: 1.1.5 -> 2.0.3
Date: Sun, 17 May 2026 03:58:02 +0000
Message-ID: <521152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521152
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tag: https://github.com/jschlatow/taskopen/releases/tag/v2.0.3
Diff: https://github.com/jschlatow/taskopen/compare/v1.1.5...v2.0.3

This would supersede #297473, opened in 2024.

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

## `nixpkgs-review` result for [#521152](https://github.com/NixOS/nixpkgs/pull/521152)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521152`
Commit: [`37a8943f86ea93a1378acd7171da1766c1026528`](https://github.com/NixOS/nixpkgs/commit/37a8943f86ea93a1378acd7171da1766c1026528) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37a8943f86ea93a1378acd7171da1766c1026528..pull/521152/head))
Merge: [`3c2f70965336bac3cae7b4533831006d0531fa5c`](https://github.com/NixOS/nixpkgs/commit/3c2f70965336bac3cae7b4533831006d0531fa5c)

Logs: https://github.com/cbrxyz/nixpkgs-review-gha/actions/runs/25980779491

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- taskopen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- taskopen

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- taskopen

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- taskopen

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521152
base-commit: af1c2c20727135b4095d317cfeb7464f00ceff26
