From: "singhc7" <singhc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] asymptote: 3.11 -> 3.12
Date: Sun, 07 Jun 2026 20:37:40 +0000
Message-ID: <529249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529249
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to version 3.12

- Added `vulkan-headers` and `glfw` to `buildInputs` to support the new
  Vulkan renderer introduced in this release.

- **Release notes:** https://asymptote.sourceforge.io/ReleaseNotes

_- **Note on `nixpkgs-review`:** The Asymptote derivation builds perfectly,
  but `nixpkgs-review` caught several downstream reverse-dependencies
  failing (like `haskellPackages.reanimate` and `qmk`), likely because they
  are incompatible with the new 3.12 Vulkan renderer._

**UPDATE:** nix-review succeeded. Follow for more in the comments down below.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/529249
base-commit: b503dde361500433ca25a32e8f4d218bf58fb659
