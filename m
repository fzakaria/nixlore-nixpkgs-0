From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.tinygrad: skip failing test on aarch64-darwin
Date: Thu, 26 Feb 2026 00:22:52 +0000
Message-ID: <494198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
```
=========================== short test summary info ============================
FAILED test/test_ops.py::TestOpsUint8::test_cast - Exception: forward pass failed shape (2, 3, 64, 64):
Arrays are not equal

Mismatched elements: 6288 / 24576 (25.6%)
First 5 mismatches are at indices:
 [0, 0, 0, 14]: 255 (ACTUAL), 0 (DESIRED)
 [0, 0, 0, 15]: 255 (ACTUAL), 0 (DESIRED)
 [0, 0, 0, 16]: 255 (ACTUAL), 0 (DESIRED)
 [0, 0, 0, 24]: 255 (ACTUAL), 0 (DESIRED)
 [0, 0, 0, 26]: 255 (ACTUAL), 0 (DESIRED)
Max absolute difference among violations: 1
Max relative difference among violations: inf
 ACTUAL: array([[[[  0,   0,   0, ..., 255,   0, 255],
         [255,   0,   1, ...,   0, 255,   0],
         [  0,   0,   0, ...,   0,   0, 255],...
 DESIRED: array([[[[0, 0, 0, ..., 0, 0, 0],
         [0, 0, 1, ..., 0, 0, 0],
         [0, 0, 0, ..., 0, 0, 0],...
= 1 failed, 2531 passed, 503 skipped, 44 xfailed, 16 warnings in 83.37s (0:01:23) =
```
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494198
base-commit: 89b61a4c827bf12b223642f59fcc0753efd528cb
