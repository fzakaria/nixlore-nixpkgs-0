From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] python3Packages: update hugging-face ecosystem
Date: Thu, 01 Oct 2026 08:54:41 +0000
Message-ID: <568954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

- **python3Packages.hf-xet: 1.6.0 -> 1.8.0** ([Diff](https://github.com/huggingface/xet-core/compare/v1.6.0...v1.8.0), [Changelog](https://github.com/huggingface/xet-core/releases/tag/v1.8.0))
  - Fix tests in the sandbox (add `writableTmpDirAsHomeHook` and `cacert`)
- **python3Packages.huggingface-hub: 1.30.0 -> 2.4.0** ([Diff](https://github.com/huggingface/huggingface_hub/compare/v1.30.0...v2.4.0), [Changelog](https://github.com/huggingface/huggingface_hub/releases/tag/v2.4.0))
- **python3Packages.diffusers: 0.38.0 -> 0.42.1** ([Diff](https://github.com/huggingface/diffusers/compare/v0.38.0...v0.42.1), [Changelog](https://github.com/huggingface/diffusers/releases/tag/v0.42.1))
- **python3Packages.kernels: 0.16.1 -> 0.17.2** ([Diff](https://github.com/huggingface/kernels/compare/v0.16.1...v0.17.2), [Changelog](https://github.com/huggingface/kernels/releases/tag/v0.17.2))
- **python3Packages.transformers: 5.17.0 -> 5.22.1** ([Diff](https://github.com/huggingface/transformers/compare/v5.17.0...v5.22.1), [Changelog](https://github.com/huggingface/transformers/releases/tag/v5.22.1))
- **python3Packages.datasets: 4.5.0 -> 5.1.0** ([Diff](https://github.com/huggingface/datasets/compare/4.5.0...5.1.0), [Changelog](https://github.com/huggingface/datasets/releases/tag/5.1.0))
- **python3Packages.tokenizers: 0.23.2 -> 0.23.3** ([Diff](https://github.com/huggingface/tokenizers/compare/v0.23.2...v0.23.3), [Changelog](https://github.com/huggingface/tokenizers/releases/tag/v0.23.3))

This PR was prepared with the assistance of Claude Code (claude-opus-5-5).

cc @osbm

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568954
base-commit: d22de2da04d232ef9b12d3708a71677e8bf8de8c
