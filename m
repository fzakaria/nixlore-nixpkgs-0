From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.tokenspeed-mla: 0.1.5 -> 0.1.0
Date: Tue, 15 Sep 2026 08:30:28 +0000
Message-ID: <563508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **tokenspeed-triton-llvm: 23.0.0-unstable-2026-04-08 -> 24.0.0-unstable-2026-08-03** ([Diff](https://github.com/llvm/llvm-project/compare/87717bf9f81f7b29466c5d9a30a3453bdfc93941...b010a18d2b648cab83c83967ff26b8fde11acdc6))
- **python3Packages.tokenspeed-triton: 3.7.10.post20260531 -> 3.8.10.post20260920** ([Diff](https://github.com/lightseekorg/triton/compare/v3.7.10.post20260531...v3.8.10.post20260920), [Changelog](https://github.com/lightseekorg/triton/releases/tag/v3.8.10.post20260920))
- **python3Packages.tokenspeed-triton-bin: 3.7.10.post20260531 -> 3.8.10.post20260920**
- **python3Packages.tokenspeed-mla: 0.1.5 -> 0.2.10** ([Diff](https://github.com/lightseekorg/tokenspeed/compare/a39b3854dfd9b08a410028dbe5260eda08ef6b63...bf2e923bb422bbc3777fec11ad6b388d2576fde1))
- **python3Packages.tokenspeed-mla-bin: 0.1.5 -> 0.2.10**

cc @Prince213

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563508
base-commit: ab763b1f52638dd1b015f9f51eb6ccd8f2196afd
