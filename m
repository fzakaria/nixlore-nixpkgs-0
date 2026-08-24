From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 24 Aug 2026 20:25:13 +0000
Message-ID: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Metal Toolchain](https://developer.apple.com/metal/tools/) for GPU development on darwin. Going to be used to build [`python313Packages.mlx`](https://github.com/NixOS/nixpkgs/blob/32f785c1d48e0a3557e4c23a5d88eff1d3a81ace/pkgs/development/python-modules/mlx/default.nix#L80-L84) with Metal support for #553128

~Only adding the latest version to get started. I based myself on the [example of `darwin.xcode`](https://github.com/NixOS/nixpkgs/blob/b88e4b032ed5c0f35aa8d698a9f50580e239db3b/pkgs/os-specific/darwin/xcode/default.nix).~

~Reference: https://developer.apple.com/documentation/xcode/downloading-and-installing-additional-xcode-components#Download-and-install-the-Metal-Toolchain~

Blocks #557732

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

Assited-by: OpenCode (DeepSeek V4.1 Flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556193
base-commit: 24942c1874a115cd76e3b85fbc7f7952b84e77ee
