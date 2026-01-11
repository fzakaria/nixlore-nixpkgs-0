From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: refactor python 3 packages
Date: Sun, 11 Jan 2026 15:31:20 +0000
Message-ID: <479056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479056
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the packaging for three Python applications (`accelergy`, `adafruit-ampy`, and `xcat`) to improve consistency, modernize the code, and fix minor issues. The main changes involve switching to the `python3Packages.buildPythonApplication` interface with the new attribute set style, updating hash and dependency handling, and fixing maintainer and license fields.

**Packaging modernization and consistency:**

* Refactored `adafruit-ampy` and `xcat` to use the attribute set (`finalAttrs`) style with `python3Packages.buildPythonApplication`, replacing the older `rec` style and updating dependency and build-system handling for better maintainability.

* Updated `accelergy` and `xcat` to use the `pyproject = true;` flag instead of `format = "pyproject";` for clearer intent and improved compatibility.

**Hash and source improvements:**

* Changed the way hashes are specified for `adafruit-ampy` and `xcat` to the new `hash` attribute, and updated the source fetching to use `finalAttrs` for versioning and tags, improving reproducibility and clarity.

**Metadata and maintainers:**

* Fixed the maintainers field in `accelergy` and `xcat` to use the correct attribute reference style, and updated the license field in `xcat` for better Nixpkgs conventions.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479056
base-commit: 685fda2187a7bceb141941113d614bd3c551a745
