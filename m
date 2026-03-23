From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.torch: 2.10.0 -> 2.11.0
Date: Mon, 23 Mar 2026 20:42:24 +0000
Message-ID: <502810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502810
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem:

- **python3Packages.torch: 2.10.0 -> 2.11.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.11.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.10.0...v2.11.0))
- **python3Packages.torchvision: 0.25.0 -> 0.26.0** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.26.0), [Diff](https://github.com/pytorch/vision/compare/v0.25.0...v0.26.0))
- **python3Packages.torchcodec: 0.10.0 -> 0.11.0** ([Changelog](https://github.com/meta-pytorch/torchcodec/releases/tag/v0.11.0), [Diff](https://github.com/meta-pytorch/torchcodec/compare/v0.10.0...v0.11.0))
- **python3Packages.torchaudio: 2.10.0 -> 2.11.0** ([Changelog](https://github.com/pytorch/audio/releases/tag/v2.11.0), [Diff](https://github.com/pytorch/audio/compare/v2.10.0...v2.11.0))

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes
cc @NixOS/cuda-maintainers

Previous update: #484881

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
GitHub: https://github.com/NixOS/nixpkgs/pull/502810
base-commit: 1bb4487b62ecbf1d0dc6f6ee4ff3933d712d8573
