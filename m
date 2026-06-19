From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.triton: 3.7.0 -> 3.7.1; python3Packages.torch: 2.12.0 -> 2.13.0
Date: Fri, 19 Jun 2026 20:55:28 +0000
Message-ID: <533426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533426
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **triton-llvm: 23.0.0-unstable-2026-01-29 -> 23.0.0-unstable-2026-06-16**
- **python3Packages.triton: 3.7.0 -> 3.7.1** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.7.1), [Diff](https://github.com/triton-lang/triton/compare/v3.7.0...v3.7.1))
- **python3Packages.torch: 2.12.0 -> 2.13.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.13.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.12.0...v2.13.0))
- **python3Packages.torchcodec: 0.14.0 -> 0.16.0** ([Changelog](https://github.com/meta-pytorch/torchcodec/releases/tag/v0.16.0), [Diff](https://github.com/meta-pytorch/torchcodec/compare/v0.14.0...v0.16.0))
- **python3Packages.torchvision: 0.27.0 -> 0.28.0** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.28.0), [Diff](https://github.com/pytorch/vision/compare/v0.27.0...v0.28.0))

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes
cc @NixOS/cuda-maintainers

Previous update: #519925, #519914 (bin)

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533426
base-commit: ca4613b74bf515883772f7667abef861dcb8201b
