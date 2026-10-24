From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rocmPackages_10 init
Date: Sat, 24 Oct 2026 02:25:56 +0000
Message-ID: <578136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578136
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

As part of introducing `rocmPackages_10` do some initial folder munging to make future github PR's readable. GIthub's general lack of support for deeper rename/move changes means duplicating the `7.2.4` code twice. Once to create a `/7` folder and package set and once to give future `/10` changes something to diff against.

The intent is to land all changes in https://github.com/NixOS/nixpkgs/compare/master...anund:nixpkgs:rocm10-scout as incremental PR's rather than 1 giant 'everything changed' and 'everything is a whole new file' PR. See https://github.com/NixOS/nixpkgs/issues/563157

Relevant actual files:
[pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/pull/578136/changes#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22)
[pkgs/development/rocm-modules/README.md](https://github.com/NixOS/nixpkgs/pull/578136/changes#diff-cbd6ea0a764867d4b38321618c40a1a07a48658658f3e0b70c47b9f3463879b8)
[pkgs/development/rocm-modules/10/default.nix](https://github.com/NixOS/nixpkgs/pull/578136/changes#diff-a78c08d7f81a66eabdfcb1b8d4c7bb89af684e0fedd87eb90271f6f7b25b38cc)
[pkgs/development/rocm-modules/7/update.nix](https://github.com/NixOS/nixpkgs/pull/578136/changes#diff-5ba182e3748c8c65908bfa851dd8e08a1bb966cba269a1d5daabfe37b9862bb7)

The rest are moves/duplicates.

cc @NixOS/rocm

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578136
base-commit: 32365732a9b058b126224676f538b6087c9c3050
