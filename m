From: "dlugoschvincent" <dlugoschvincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obs-studio-plugins.obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Fri, 27 Feb 2026 14:53:08 +0000
Message-ID: <494835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494835
X-GitHub-Login: dlugoschvincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## obs-backgroundremoval: 1.1.13 -> 1.3.7

  Update `obs-backgroundremoval` to `1.3.7` and adapt the derivation to upstream build-system changes so it builds in nixpkgs with system dependencies.

  - source moved from `occ-ai/obs-backgroundremoval` to `royshil/obs-backgroundremoval`
  - updated source hash for `1.3.7`
  - added `pkg-config` to `nativeBuildInputs`
  - switched CMake preset from `linux-x86_64` to `ubuntu-x86_64`
  - added `-DUSE_PKGCONFIG=ON` and `-DVCPKG_TARGET_TRIPLET=` to prefer nixpkgs-provided deps and avoid vcpkg triplet issues
  - removed   "-DUSE_SYSTEM_OPENCV=ON" "-DDISABLE_ONNXRUNTIME_GPU=ON" as these where ignored during compilation anyways

  Upstream release notes/changelog:
  - https://github.com/royshil/obs-backgroundremoval/releases/tag/1.3.7
  - https://github.com/royshil/obs-backgroundremoval/compare/1.1.13...1.3.7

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
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (`obs-backgroundremoval` installs OBS plugin files under `lib/obs-plugins`, no `bin/` executables.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494835
base-commit: 5328032d5d4bc155c0dc2a574710a9c556d0a3cf
