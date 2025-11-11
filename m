From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ubpm: 0.10.0 -> 0.13.0-unstable-2025-10-18, migrate to pkgs/by-name, migrate from `Qt5` to `Qt6`
Date: Tue, 11 Nov 2025 03:25:44 +0000
Message-ID: <460553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Updates to `ubpm`

[Release notes for 0.13.0](https://codeberg.org/LazyT/ubpm/releases/tag/1.13.0)
[Diff from 0.10.0 to 0.13.0](https://codeberg.org/LazyT/ubpm/compare/1.10.0...1.13.0)

This PR introduces several improvements to the `ubpm` package:

- **Location migration:** Migrated the package from `pkgs/applications/misc/ubpm` to `pkgs/by-name/ub/ubpm`.
- **Version update:** Upgraded from 0.10.0 to 0.13.0-unstable-2025-10-18. The unstable commit is tracked because the main branch includes important fixes for `Qt 6.10`.
- **Qt upgrade:** Migrated from `Qt 5` to `Qt 6`.
- **Modernisation:** Added `meta.changelog` and applied other minor improvements to align with current packaging standards.
- **Build flags:** Enabled the following `qmakeFlags`: `DISTRIBUTION`, `UPDATE_HIDE`, and `UPDATE_DISABLE`. These flags help upstream distributors like `nixpkgs` indicate that the package is externally maintained and prevent the software from attempting self-updates.

Closes: https://github.com/NixOS/nixpkgs/issues/395961
Supersedes: https://github.com/NixOS/nixpkgs/pull/395973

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460553
base-commit: e3a74fdac2f4d0c1b0ee4f3276981212a0018320
