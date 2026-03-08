From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sun, 08 Mar 2026 16:32:32 +0000
Message-ID: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildLakePackage` + `leanPackages`: nixpkgs-native Lean 4/Lake builder and mathlib package set.

Deps via nix-packaged `leanDeps`, FOD `lakeHash`, or both. Setup hook propagates `LEAN_PATH`. Uses Lake's `package-overrides.json` to redirect deps to local paths. `leanPackages` provides batteries, aesop, Qq, proofwidgets, plausible, LeanSearchClient, Cli, importGraph, mathlib at v4.28.0.

## Things done

- Built on platform:
  - [x] x86_64-linux ([ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.497946&attempt_id=a1eed8c0-5b30-42e5-86fd-5bcc182f1287))
  - [x] aarch64-linux ([ofborg](https://logs.ofborg.org/?key=nixos/nixpkgs.497946&attempt_id=046ca588-57f3-4a1a-8d17-7fe9773ca236))
  - [ ] x86_64-darwin
  - [x] aarch64-darwin ([nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4063963200))
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [x] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

cc @danielbritten @jthulhu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497946
base-commit: e3e9c86e417526b2e5c43126fb1e4c2f4147fbc1
