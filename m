From: "alexneargarder" <alexneargarder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sourcegit: add libGL to runtimeDeps
Date: Sun, 22 Feb 2026 09:42:33 +0000
Message-ID: <492985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492985
X-GitHub-Login: alexneargarder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without libglvnd, Avalonia can't load libGL.so/libGLX.so and falls back to
software Skia rendering, which causes a lot of UI lag that scales with window
size.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality
- [ ] Ran [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review#usage) on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module
  - [ ] Module update: when the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492985
base-commit: 4097cf1ac40f2fdf30d82410f430f2cca0d43e3a
