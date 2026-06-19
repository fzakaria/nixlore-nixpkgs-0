From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] python3Packages.jupyterlab: 4.5.10 -> 4.6.3
Date: Fri, 19 Jun 2026 02:56:46 +0000
Message-ID: <533165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533165
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release: https://github.com/jupyterlab/jupyterlab/releases/tag/v4.6.2

This update drops the `setuptools` build dependency and instead requires `jupyter-builder` (build and runtime dependency). I've included this package with `lib.teams.jupyter` as maintainers and myself to `lib.teams.jupyter`.

fixes https://github.com/NixOS/nixpkgs/issues/548544

## Things done

- **maintainers: add haansn08 to teams.jupyter**
- **python3Packages.jupyter-builder: init at 1.2.2**
- **python3Packages.jupyter-server: 2.17.0 -> 2.20.0** ([Diff](https://github.com/jupyter-server/jupyter_server/compare/v2.17.0...v2.20.0), [Changelog](https://github.com/jupyter-server/jupyter_server/blob/v2.20.0/CHANGELOG.md))
- **python3Packages.notebook: 7.5.6 -> 7.6.2** ([Diff](https://github.com/jupyter/notebook/compare/v7.5.6...v7.6.2), [Changelog](https://github.com/jupyter/notebook/blob/v7.6.2/CHANGELOG.md))
- **python3Packages.jupyterlab: 4.5.10 -> 4.6.3** ([Diff](https://github.com/jupyterlab/jupyterlab/compare/v4.5.10...v4.6.3), [Changelog](https://github.com/jupyterlab/jupyterlab/blob/v4.6.3/CHANGELOG.md))
- **python3Packages.qgrid: cleanup, fix build**
- **python3Packages.jupytext: 1.18.1 -> 1.19.5** ([Diff](https://github.com/mwouts/jupytext/compare/v1.18.1...v1.19.5), [Changelog](https://github.com/mwouts/jupytext/blob/v1.19.5/CHANGELOG.md))
- **python3Packages.jupyter-nbextensions-configurator: add missing build-system, cleanup**
- **python3Packages.ipympl: enable __structuredAttrs**
- **python3Packages.jupyterlab-execute-time: cleanup, fix build**
- **python3Packages.bqscales: cleanup, fix build**
- **python3Packages.jupyter-ydoc: 3.4.1 -> 4.1.1** ([Diff](https://github.com/jupyter-server/jupyter_ydoc/compare/v3.4.1...v4.1.1), [Changelog](https://github.com/jupyter-server/jupyter_ydoc/blob/v4.1.1/CHANGELOG.md))
- **python3Packages.jupyter-server-ydoc: 2.4.0 -> 3.0.0** ([Diff](https://github.com/jupyterlab/jupyter-collaboration/compare/v4.4.0...v5.0.0), [Changelog](https://github.com/jupyterlab/jupyter-collaboration/blob/v5.0.0/CHANGELOG.md))
- **python3Packages.jupyter-collaboration: 4.4.0 -> 5.0.0** ([Diff](https://github.com/jupyterlab/jupyter-collaboration/compare/v4.4.0...v5.0.0), [Changelog](https://github.com/jupyterlab/jupyter-collaboration/blob/v5.0.0/CHANGELOG.md))
- **python3Packages.jupyter-collaboration-ui: 2.4.1 -> 3.0.0** ([Diff](https://github.com/jupyterlab/jupyter-collaboration/compare/v4.4.0...v5.0.0), [Changelog](https://github.com/jupyterlab/jupyter-collaboration/blob/v5.0.0/CHANGELOG.md))
- **python3Packages.jupyter-docprovider: 2.4.1 -> 3.0.0** ([Diff](https://github.com/jupyterlab/jupyter-collaboration/compare/v4.4.0...v5.0.0), [Changelog](https://github.com/jupyterlab/jupyter-collaboration/blob/v5.0.0/CHANGELOG.md))
- **python3Packages.ipytablewidgets: 0.3.2 -> 0.3.4** ([Diff](https://github.com/progressivis/ipytablewidgets/compare/0.3.2...0.3.4))
- **python3Packages.jupyterlab-git-core: 0.54.0 -> 0.54.1** ([Diff](https://github.com/jupyterlab/jupyterlab-git/compare/v0.54.0...v0.54.1), [Changelog](https://github.com/jupyterlab/jupyterlab-git/blob/v0.54.1/CHANGELOG.md))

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## AI notice

Claude was used to help me with this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533165
base-commit: 07284745e766c299ce1f35d88ee7d1cfbc7b8043
