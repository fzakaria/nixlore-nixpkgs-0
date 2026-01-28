From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Wed, 28 Jan 2026 22:13:17 +0000
Message-ID: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem:

- **python3Packages.triton: move env vars into env for structuredAttrs**
- **triton-llvm: 22.0.0-unstable-2025-07-16 -> 22.0.0-2025-09-26**
- **python3Packages.triton: 3.5.1 -> 3.6.0** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.6.0), [Diff](https://github.com/triton-lang/triton/compare/v3.5.1...v3.6.0))
- **python3Packages.torch: use finalAttrs pattern**
- **python3Packages.torch: 2.9.1 -> 2.10.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.10.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.9.1...v2.10.0))
- ~~**python3Packages.torchaudio: 2.9.1 -> 2.10.0** ([Changelog](https://github.com/pytorch/audio/releases/tag/v2.10.0), [Diff](https://github.com/pytorch/audio/compare/v2.9.1...v2.10.0))~~
- **python3Packages.torchaudio: use finalAttrs**
- ~~**python3Packages.torchvision: 0.24.1 -> 0.25.0** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.25.0), [Diff](https://github.com/pytorch/vision/compare/v0.24.1...v0.25.0))~~
- **python3Packages.torchvision: use finalAttrs**
- ~~**python3Packages.torchao: 0.15.0 -> 0.16.0** `([Changelog](https://github.com/pytorch/ao/releases/tag/v0.16.0), [Diff](https://github.com/pytorch/ao/compare/v0.15.0...v0.16.0))~~
- ~~**python3Packages.executorch: 1.0.1 -> 1.1.0** ([Changelog](https://github.com/pytorch/executorch/releases/tag/v1.1.0), [Diff](https://github.com/pytorch/executorch/compare/v1.0.1...v1.1.0))~~

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes
cc @NixOS/cuda-maintainers

Previous update: #462810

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
GitHub: https://github.com/NixOS/nixpkgs/pull/484881
base-commit: 89bb5c5da7a857869cc88ef9b856bffdff8af264
