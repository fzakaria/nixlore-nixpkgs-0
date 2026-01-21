From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.triton-bin: 3.5.1 -> 3.6.0; python3Packages.torch-bin: 2.9.1 -> 2.10.0
Date: Wed, 21 Jan 2026 22:35:33 +0000
Message-ID: <482451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem (**binary packages ONLY**):

- **python3Packages.triton-bin: 3.5.1 -> 3.6.0** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.6.0), [Diff](https://github.com/triton-lang/triton/compare/v3.5.1...v3.6.0))
- **python3Packages.torch-bin: 2.9.1 -> 2.10.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.10.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.9.1...v2.10.0))
- **python3Packages.torchaudio-bin: 2.9.1 -> 2.10.0** ([Changelog](https://github.com/pytorch/audio/releases/tag/v2.10.0), [Diff](https://github.com/pytorch/audio/compare/v2.9.1...v2.10.0))
- **python3Packages.torchvision-bin: 2.9.1 -> 2.10.0** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.24.1), [Diff](https://github.com/pytorch/vision/compare/v0.24.0...v0.24.1))

cc @SomeoneSerge @junjihashimoto

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482451
base-commit: 691a69afc89d3ec8abd87dd65ef069e8d70b1574
