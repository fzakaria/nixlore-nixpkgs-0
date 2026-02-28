From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] python3Packages.flashinfer: 0.6.1 -> 0.6.4
Date: Sat, 28 Feb 2026 10:30:38 +0000
Message-ID: <495151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.apache-tvm-ffi: init at 0.1.9**
  - https://github.com/apache/tvm-ffi
- **python3Packages.flashinfer: 0.6.1 -> 0.6.4**
  - Diff: https://github.com/flashinfer-ai/flashinfer/compare/v0.6.1...v0.6.4
- **python3Packages.cuda-pathfinder: init at 1.4.0**
- **python3Packages.cupy: add GaetanLepage to maintainers**
- **python3Packages.cupy: 13.6.0 -> 14.0.1**
  - Diff: https://github.com/cupy/cupy/compare/v13.6.0...v14.0.1
  - Changelog: https://github.com/cupy/cupy/releases/tag/v14.0.1
- **python3Packages.rembg: fix cuda build**
- **python3Packages.pynndescent: skip failing tests**
- **python3Packages.hatch-min-requirements: cleanup, fix**
- **python3Packages.scanpy: fix build**
- **python3Packages.skrl: cleanup, fix**

cc @breakds @daniel-fahey

Fixes #495830

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495151
base-commit: fad1d272ba0262db2358a06e2dad62f8c3a1ecd1
