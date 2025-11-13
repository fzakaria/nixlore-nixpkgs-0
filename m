From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.triton: 3.5.0 -> 3.5.1; python3Packages.torch: 2.8.0 -> 2.9.0
Date: Thu, 13 Nov 2025 13:00:58 +0000
Message-ID: <461241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461241
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Update the torch ecosystem:

- **python3Packages.triton: 3.5.0 -> 3.5.1** ([Changelog](https://github.com/triton-lang/triton/releases/tag/v3.5.1), [Diff](https://github.com/triton-lang/triton/compare/v3.5.0...v3.5.1))
- **python3Packages.torch: 2.9.0 -> 2.9.1** ([Changelog](https://github.com/pytorch/pytorch/releases/tag/v2.9.1), [Diff](https://github.com/pytorch/pytorch/compare/v2.9.0...v2.9.1))
- **python3Packages.torchaudio: 2.9.0 -> 2.9.1** ([Changelog](https://github.com/pytorch/audio/releases/tag/v2.9.1), [Diff](https://github.com/pytorch/audio/compare/v2.9.0...v2.9.1))
- **python3Packages.torchvision: 2.9.0 -> 2.9.1** ([Changelog](https://github.com/pytorch/vision/releases/tag/v0.24.1), [Diff](https://github.com/pytorch/vision/compare/v0.24.0...v0.24.1))

cc @teh @thoughtpolice @tscholak @junjihashimoto @ericsagnes

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/461241
base-commit: 191b40beac80a148d7924a5ad6a09f5fb1dc126a
