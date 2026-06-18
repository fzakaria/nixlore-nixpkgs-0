From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] datalab: init at 1.2.1
Date: Thu, 18 Jun 2026 11:16:26 +0000
Message-ID: <532949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[DataLab](https://github.com/DataLab-Platform/DataLab) is an open-source platform for scientific and technical data processing and visualization.

This PR also adds the following dependencies:
- [sigima](https://github.com/DataLab-Platform/Sigima): scientific computing engine for 1D signals and 2D images
- [sphinx-gallery](https://github.com/sphinx-gallery/sphinx-gallery): Sphinx extension for automatic generation of an example gallery
- [intersphinx-registry](https://github.com/Quansight-labs/intersphinx_registry): utility package that provides a default intersphinx mapping
- [jupyterlite-sphinx](https://github.com/jupyterlite/jupyterlite-sphinx): Sphinx extension that integrates JupyterLite within your Sphinx documentation
- [jupyterlite-core](https://github.com/jupyterlite/jupyterlite): wasm powered Jupyter running in the browser

Tracking: https://github.com/ngi-nix/projects/issues/1092

**PS:** I've had issues running datalab with qt6, although it [should be compatible](https://datalab-platform.com/en/release_notes/release_1.01.html#:~:text=PyQt6%20compatibility) with it. For the time being, I've decided to just go with qt5 and leave any qt6 migration to a followup.

> [!NOTE]
> Work done as part of the [Nix@NGI](https://nixos.org/community/teams/ngi/) packaging effort

[DataLab Demo.webm](https://github.com/user-attachments/assets/9c05e62b-247f-480d-a28a-76680ba0e950)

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532949
base-commit: 7b725e38dff5b1c9104c7efc3f5a2abefaaa51aa
