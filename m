From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.triton: 3.7.1 -> 3.8.0; python3Packages.torch: 2.13.0 -> 2.14.1
Date: Thu, 03 Sep 2026 13:08:04 +0000
Message-ID: <559522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **triton-llvm: 23.0.0-unstable-2026-06-16 -> 23.0.0-unstable-2026-08-17**
- **python3Packages.triton: 3.7.1 -> 3.8.0** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.8.0), [Diff](https://github.com/triton-lang/triton/compare/v3.7.1...v3.8.0))
- **python3Packages.torch: 2.13.0 -> 2.14.1** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.14.1), [Diff](https://github.com/pytorch/pytorch/compare/v2.13.0...v2.14.1))
- **python3Packages.torchvision: 0.28.0 -> 0.29.1** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.29.1), [Diff](https://github.com/pytorch/vision/compare/v0.28.0...v0.29.1))

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes @ethancedwards8
cc @NixOS/cuda-maintainers
cc @LunNova

Previous update: #519925, #519914 (bin)

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559522
base-commit: 9c8e7f5f6c255f16849e10e5a83c1b7eae544244
