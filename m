From: "NeuralModder" <NeuralModder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] airshipper: 0.17 -> 0.18
Date: Thu, 05 Nov 2026 20:26:55 +0000
Message-ID: <583775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583775
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update that, among some other things, fixes airshipper's part of #576544.
Also, we've switched our crypto library from openssl to [ring](https://docs.rs/ring), which, being a plain old rust crate, doesn't have the option to be dynamically linked (and thus being updated downstream without patching). Sorry about that.
To the merging maintainer: it would be advisable to add the `backport release-26.05` label.

Cc @pbsds

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [~] [Package tests] at `passthru.tests`.
  - [~] [NixOS tests] in [nixos/tests].
  - [~] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [~] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [~] Module addition: when adding a new NixOS module.
  - [~] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583775
base-commit: 3b3daeef96bb2c65a86be0016d5a9764d86be060
