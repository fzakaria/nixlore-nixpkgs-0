From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] python3Packages.jax: 0.8.2 -> 0.9.2
Date: Tue, 20 Jan 2026 23:37:55 +0000
Message-ID: <482118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.jax: 0.8.2 -> 0.9.0**
  - Diff: https://github.com/jax-ml/jax/compare/jax-v0.8.2...jax-v0.9.0
  - Changelog: https://github.com/jax-ml/jax/releases/tag/jax-v0.9.0
- **python3Packages.jax: 0.9.0 -> 0.9.0.1**
  - Diff: https://github.com/jax-ml/jax/compare/jax-v0.9.0...jax-v0.9.0.1
  - Changelog: https://github.com/jax-ml/jax/releases/tag/jax-v0.9.0.1
- **python3Packages.jax: 0.9.0.1 -> 0.9.1**
  - Diff: https://github.com/jax-ml/jax/compare/jax-v0.9.0.1...jax-v0.9.1
  - Changelog: https://github.com/jax-ml/jax/releases/tag/jax-v0.9.1
- **python3Packages.jax: 0.9.1 -> 0.9.2**
  - Diff: https://github.com/jax-ml/jax/compare/jax-v0.9.1...jax-v0.9.2
  - Changelog: https://github.com/jax-ml/jax/releases/tag/jax-v0.9.2
- **python3Packages.orbax-checkpoint: 0.11.30 -> 0.11.32**
  - Diff: https://github.com/google/orbax/compare/v0.11.30...v0.11.32
  - Changelog: https://github.com/google/orbax/blob/v0.11.32/checkpoint/CHANGELOG.md
- **python3Packages.jaxtyping: 0.3.5 -> 0.3.9**
  - Diff: https://github.com/patrick-kidger/jaxtyping/compare/v0.3.5...v0.3.9
  - Changelog: https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.3.9
- **python3Packages.equinox: skip failing test**
- **python3Packages.equinox: 0.13.2 -> 0.13.5**
  - Diff: https://github.com/patrick-kidger/equinox/compare/v0.13.2...v0.13.5
  - Changelog: https://github.com/patrick-kidger/equinox/releases/tag/v0.13.5
- **python3Packages.orbax-export: init at 0.0.8**
- **python3Packages.flax: 0.12.2 -> 0.12.6**
  - Diff: https://github.com/google/flax/compare/v0.12.2...v0.12.6
  - Changelog: https://github.com/google/flax/releases/tag/v0.12.6
- **python3Packages.lineax: 0.0.8 -> 0.1.0**
  - Diff: https://github.com/patrick-kidger/lineax/compare/v0.0.8...v0.1.0
  - Changelog: https://github.com/patrick-kidger/lineax/releases/tag/v0.1.0
- **python3Packages.optax: 0.2.6 -> 0.2.7**
  - Diff: https://github.com/google-deepmind/optax/compare/v0.2.6...v0.2.7
  - Changelog: https://github.com/deepmind/optax/releases/tag/v0.2.7
- **python3Packages.optimistix: 0.0.11 -> 0.1.0**
  - Diff: https://github.com/patrick-kidger/optimistix/compare/v0.0.11...v0.1.0
  - Changelog: https://github.com/patrick-kidger/optimistix/releases/tag/v0.1.0
- **python3Packages.optax: 0.2.6 -> 0.2.8**
  - Diff: https://github.com/deepmind/optax/compare/v0.2.6...v0.2.8
  - Changelog: https://github.com/deepmind/optax/releases/tag/v0.2.8
- **python3Packages.distrax: skip failing test**
- **python3Packages.flowmc: skip failing tests**
- **python3Packages.numpyro: skip failing tests**
- **python3Packages.pytensor: skip crashing test**
- **python3Packages.clu: add missing chex test dependency**
- **python3Packages.bambi: fix broken test**

---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/482118
base-commit: c1410b5c7c2464d238761af544c84ae0d6401cb5
