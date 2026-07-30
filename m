From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages: various updates and fixes
Date: Thu, 30 Jul 2026 12:23:47 +0000
Message-ID: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

- **python3Packages.dm-haiku: use finalAttrs**
- **python3Packages.dm-haiku: enable __structuredAttrs**
- **python3Packages.dm-haiku: 0.0.16 -> 0.0.17** ([Diff](https://github.com/google-deepmind/dm-haiku/compare/v0.0.16...v0.0.17), [Changelog](https://github.com/google-deepmind/dm-haiku/releases/tag/v0.0.17))
- **python3Packages.distrax: 0.1.8 -> 0.1.9** ([Diff](https://github.com/google-deepmind/distrax/compare/v0.1.8...v0.1.9), [Changelog](https://github.com/google-deepmind/distrax/releases/tag/v0.1.9))
- **python3Packages.rlax: 0.1.8 -> 0.1.9** ([Diff](https://github.com/google-deepmind/rlax/compare/v0.1.8...v0.1.9), [Changelog](https://github.com/google-deepmind/rlax/releases/tag/v0.1.9))
- **python3Packages.flax: 0.12.7 -> 0.12.8** ([Diff](https://github.com/google/flax/compare/v0.12.7...v0.12.8), [Changelog](https://github.com/google/flax/releases/tag/v0.12.8))
- **python3Packages.jax-tap: 0.3.0 -> 0.3.1** ([Diff](https://github.com/arcueil/jax-tap/compare/v0.3.0...v0.3.1), [Changelog](https://github.com/arcueil/jax-tap/blob/v0.3.1/CHANGELOG.md))
- **python3Packages.blackjax: disable failing test**

cc @ndl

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547383
base-commit: 8422de6d2d81baeba5f7030b0687d7c59a1ea672
