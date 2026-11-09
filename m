From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] cudaPackages: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:25 +0000
Message-ID: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **cudaPackages.buildRedist: conditionally use pkgConfigCheckHook**
- **cudaPackages.cuda_cudart: use pkgConfigCheckHook**
- **cudaPackages.cuda_nvrtc: use pkgConfigCheckHook**
- **cudaPackages.cuda_opencl: use pkgConfigCheckHook**
- **cudaPackages.libcublas: use pkgConfigCheckHook**
- **cudaPackages.libcufft: use pkgConfigCheckHook**
- **cudaPackages.libcufile: use pkgConfigCheckHook**
- **cudaPackages.libcuobjclient: use pkgConfigCheckHook**
- **cudaPackages.libcurand: use pkgConfigCheckHook**
- **cudaPackages.libcusolver: use pkgConfigCheckHook**
- **cudaPackages.libcusparse: use pkgConfigCheckHook**
- **cudaPackages.libnpp: use pkgConfigCheckHook**
- **cudaPackages.libnvfatbin: use pkgConfigCheckHook**
- **cudaPackages.libnvjitlink: use pkgConfigCheckHook**
- **cudaPackages.libnvjpeg: use pkgConfigCheckHook**

Sponsored by exa.ai

stacked on https://github.com/NixOS/nixpkgs/pull/585253

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585270
base-commit: 6ae15396a92318fab8ad7f1a13200f9b60670ab1
