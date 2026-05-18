From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.nbdime: 4.0.3 -> 4.0.4
Date: Mon, 18 May 2026 21:51:28 +0000
Message-ID: <521732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521732
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #490016. In addition, this PR removes some dependencies that upstream also removed (inspect pyproject.toml in diff [v4.3.0...v4.0.4](https://github.com/jupyter/nbdime/compare/v4.0.3...v4.0.4#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711))

Build failures in spsdk are due to pytest-notebook build failure and unrelated to nbdime, see [Hydra](https://hydra.nixos.org/build/328961191).

## Things done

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `06a59dcb2bc99dfa13d158ca5fe372562794026a`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git.dist
- python314Packages.nbdime
- python314Packages.nbdime.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521732
base-commit: 15cc85220a16a2863be57c43c9f6ecd7402b9e51
