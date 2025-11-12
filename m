From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] electron-{source,bin,chromedriver}: updates, electron-source_39: fix build
Date: Wed, 12 Nov 2025 13:17:56 +0000
Message-ID: <460922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460922
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/electron/electron/releases/tag/v37.10.0
Diff: https://github.com/electron/electron/compare/refs/tags/v37.9.0...v37.10.0

Changelog: https://github.com/electron/electron/releases/tag/v38.7.0
Diff: https://github.com/electron/electron/compare/refs/tags/v38.6.0...v38.7.0

Changelog: https://github.com/electron/electron/releases/tag/v39.1.2
Diff: https://github.com/electron/electron/compare/refs/tags/v39.1.1...v39.1.2
Changelog: https://github.com/electron/electron/releases/tag/v39.2.0
Diff: https://github.com/electron/electron/compare/refs/tags/v39.1.2...v39.2.0

Fixes build of `electron_39` that was mentioned in https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3518742383, breaking change was in commit https://github.com/NixOS/nixpkgs/pull/459455/commits/6236808dd4afde2b99d8ff0424e661d1ed1cfe8f.

ZHF: #457852

Fixes https://github.com/NixOS/nixpkgs/issues/461712

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/460922
base-commit: 13ef5aeff48c2f2503a356a063028dfb406856da
