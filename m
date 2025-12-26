From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] weblate: 5.14.3 -> 5.15.1, python3Packages.translate-toolkit: 3.16.1 -> 3.17.5, python3Packages.(unicode-segmentation-rs|pyaskalono): init
Date: Fri, 26 Dec 2025 11:16:47 +0000
Message-ID: <474309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474309
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### weblate: 5.14.3 -> 5.15.1

Fixes CVE-2025-67492, CVE-2025-64725, CVE-2025-67715, CVE-2025-68398
and CVE-2025-68279.

Changes:
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.1
https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.15.0

### python3Packages.translate-toolkit: 3.16.1 -> 3.17.5

Changes:
https://github.com/translate/translate/releases/tag/3.16.2
https://github.com/translate/translate/releases/tag/3.16.3
https://github.com/translate/translate/releases/tag/3.17.0
https://github.com/translate/translate/releases/tag/3.17.1
https://github.com/translate/translate/releases/tag/3.17.2
https://github.com/translate/translate/releases/tag/3.17.3
https://github.com/translate/translate/releases/tag/3.17.4
https://github.com/translate/translate/releases/tag/3.17.5

### python3Packages.pyaskalono: init at 0.2.0

Needed to bump Weblate.

https://github.com/kumekay/pyaskalono

### python3Packages.unicode-segmentation-rs: init at 0.2.1

Needed to bump `translate-toolkit` (bump which is needed to bump Weblate).

https://github.com/WeblateOrg/unicode-segmentation-rs/

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474309`
Commit: `3e368846c9e61312addd80c856ccecad521c0c5e`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- python312Packages.pyaskalono
- python312Packages.pyaskalono.dist
- python312Packages.translate-toolkit
- python312Packages.translate-toolkit.dist
- python312Packages.translation-finder
- python312Packages.translation-finder.dist
- python312Packages.unicode-segmentation-rs
- python312Packages.unicode-segmentation-rs.dist
- python312Packages.weblate-language-data
- python312Packages.weblate-language-data.dist
- python313Packages.pyaskalono
- python313Packages.pyaskalono.dist
- python313Packages.translate-toolkit
- python313Packages.translate-toolkit.dist
- python313Packages.translation-finder
- python313Packages.translation-finder.dist
- python313Packages.unicode-segmentation-rs
- python313Packages.unicode-segmentation-rs.dist
- python313Packages.weblate-language-data
- python313Packages.weblate-language-data.dist
- weblate
- weblate.dist
- weblate.static

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474309
base-commit: 4e4c01ef8b25bdfb874ae50cfd0d45e1caf7ae0b
