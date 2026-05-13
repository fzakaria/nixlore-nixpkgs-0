From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Wed, 13 May 2026 21:23:44 +0000
Message-ID: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem:

- **python3Packages.triton: 3.6.0 -> 3.7.0** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.7.0), [Diff](https://github.com/triton-lang/triton/compare/v3.6.0...v3.7.0))
- **python3Packages.triton: hardcode CC for runtime JIT compilation**
- **python3Packages.triton: better stdenv selection**
- **rocmPackages.rocprofiler-sdk: fix segfault when importing torch**
- **python3Packages.torch: 2.11.0 -> 2.12.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.11.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.11.0...v2.12.0))
- **python3Packages.torch: remove runtime requirement on ninja**
- **python3Packages.bitsandbytes: add missing ninja build-system**
- **python3Packages.torch: do not propagate compiler up**
- **python3Packages.torch: gate CUDAToolkit_VERSION cmake flag on cudaSupport**
- **python3Packages.torchcodec: 0.11.1 -> 0.14.0** ([Changelog](https://github.com/pytorch/torchcodec/releases/tag/v0.14.0), [Diff](https://github.com/pytorch/torchcodec/compare/v0.11.1...v0.14.0))
- **python3Packages.torchvision: 0.26.0 -> 0.27.0** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.26.0), [Diff](https://github.com/pytorch/vision/compare/v0.25.0...v0.26.0))
- **python3Packages.executorch: 1.2.0 -> 1.3.1** ([Changelog](https://github.com/pytorch/executorch/releases/tag/v1.3.1), [Diff](https://github.com/pytorch/executorch/compare/v1.2.0...v1.3.1))
- **python3Packages.torchdata: skip failing test**

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes
cc @NixOS/cuda-maintainers

Previous update: #502810

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519925
base-commit: 9068ce4c75de8ac29f01ab98004355ce285d6094
