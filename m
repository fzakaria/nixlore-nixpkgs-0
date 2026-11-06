From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.triton: 3.8.0 -> 3.9.0; python3Packages.torch: 2.14.1 -> 2.15.0
Date: Fri, 06 Nov 2026 23:52:17 +0000
Message-ID: <584207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **triton-llvm: 23.0.0-unstable-2026-08-17 -> 24.0.0-unstable-2026-08-03**
- **python3Packages.triton: 3.8.0 -> 3.9.0** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.9.0), [Diff](https://github.com/triton-lang/triton/compare/v3.8.0...v3.9.0))
- **python3Packages.torch: 2.14.1 -> 2.15.0** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.15.0), [Diff](https://github.com/pytorch/pytorch/compare/v2.14.1...v2.15.0))
- **python3Packages.torchvision: 0.29.1 -> 0.29.2** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.29.2), [Diff](https://github.com/pytorch/vision/compare/v0.29.1...v0.29.2))
- **python3Packages.torchaudio: 2.11.0 -> 2.11.1** ([Changelog](https://github.com/pytorch/audio/releases/tag/v2.11.1), [Diff](https://github.com/pytorch/audio/compare/v2.11.0...v2.11.1))

Binary update: #584198

cc @nixos/cuda-maintainers

AI disclosure: these changes were prepared with Claude Code (claude-opus-5-5). Each commit carries an `Assisted-by:` trailer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584207
base-commit: 50a9e526bfd49cf967fad8049c6d0cecd61a91af
