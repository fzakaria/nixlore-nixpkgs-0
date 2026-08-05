From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] python3Packages.apache-tvm-ffi: 0.1.12 -> 0.1.13-post2
Date: Wed, 05 Aug 2026 11:40:27 +0000
Message-ID: <549501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549501
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.apache-tvm-ffi: 0.1.12 -> 0.1.13-post2** ([Diff](https://github.com/apache/tvm-ffi/compare/v0.1.12...v0.1.13-post2), [Changelog](https://github.com/apache/tvm-ffi/releases/tag/v0.1.13-post2))
- **python3Packages.torch-c-dlpack-ext: enable __structuredAttrs**
- **python3Packages.torch-c-dlpack-ext: fix version**
- **python3Packages.tilelang: 0.1.11 -> 0.1.13** ([Diff](https://github.com/tile-ai/tilelang/compare/v0.1.11...v0.1.13), [Changelog](https://github.com/tile-ai/tilelang/releases/tag/v0.1.13))
- **python3Packages.kserve: relax pandas**
- **python3Packages.kserve: skip failing test**
- **python3Packages.tensordict: skip failing test**
- **python3Packages.torchrl: 0.13.1 -> 0.13.3** ([Diff](https://github.com/pytorch/rl/compare/v0.13.1...v0.13.3), [Changelog](https://github.com/pytorch/rl/releases/tag/v0.13.3))
- **python3Packages.hoptorch: remove unused inputs**

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549501
base-commit: e8e1bac8bf370953f21f73b02ed11b12c4da9ded
