From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] harlequin: 2.6.0 -> 2.8.1
Date: Wed, 05 Aug 2026 21:36:51 +0000
Message-ID: <549681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.google-cloud-bigquery: add missing packaging dependency**
- **python3Packages.textual-fastdatatable: 0.14.0 -> 0.17.0** ([Diff](https://github.com/tconbeer/textual-fastdatatable/compare/v0.14.0...v0.17.0), [Changelog](https://github.com/tconbeer/textual-fastdatatable/releases/tag/v0.17.0))
- **python3Packages.textual-textarea: 0.17.3 -> 0.18.1** ([Diff](https://github.com/tconbeer/textual-textarea/compare/v0.17.3...v0.18.1), [Changelog](https://github.com/tconbeer/textual-textarea/releases/tag/v0.18.1))
- **harlequin: 2.6.0 -> 2.8.1** ([Diff](https://github.com/tconbeer/harlequin/compare/v2.6.0...v2.8.1), [Changelog](https://github.com/tconbeer/harlequin/releases/tag/v2.8.1))

cc @pcboy

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549681
base-commit: d027effae563ec829b37b0c0d611bd0121143576
