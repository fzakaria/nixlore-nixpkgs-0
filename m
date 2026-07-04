From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.quack-kernels: 0.5.3 -> 0.6.5, python3Packages.nvidia-cutlass-dsl: 4.6.0.dev0 -> 4.7.1, python3Packages.flash-attn-4: 4.0.0.beta20 -> 4.0.0.beta30
Date: Sat, 04 Jul 2026 13:25:11 +0000
Message-ID: <538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538374
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.nvidia-cutlass-dsl: 4.6.0.dev0 -> 4.7.1**
- **python3Packages.quack-kernels: 0.5.3 -> 0.6.5** ([Diff](https://github.com/Dao-AILab/quack/compare/v0.5.3...v0.6.5), [Changelog](https://github.com/Dao-AILab/quack/releases/tag/v0.6.5))
- **python3Packages.flash-attn-4: 4.0.0.beta20 -> 4.0.0.beta30** ([Diff](https://github.com/Dao-AILab/flash-attention/compare/fa4-v4.0.0.beta20...fa4-v4.0.0.beta30), [Changelog](https://github.com/Dao-AILab/flash-attention/releases/tag/fa4-v4.0.0.beta30))
- **python3Packages.tokenspeed-mla: fix nvidia_cutlass_dsl binary patching**

~~Let's wait for the FA4 beta release.~~

cc @NixOS/cuda-maintainers

Partly assisted by Claude code.

---

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/538374
base-commit: 654e59351405ac22199fbf069bb89c2d9cc4191c
