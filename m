From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] faugus-launcher: 1.11.8 -> 1.13.9, patch for lsfg-vk
Date: Sun, 11 Jan 2026 20:21:36 +0000
Message-ID: <479137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479137
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bumps to 1.13.9
- Patches for lsfg-vk support

Changelogs:
- https://github.com/Faugus/faugus-launcher/releases/tag/1.12.1
- https://github.com/Faugus/faugus-launcher/releases/tag/1.12.2
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.1
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.3
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.4
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.5
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.6
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.7
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.8
- https://github.com/Faugus/faugus-launcher/releases/tag/1.13.9

Diff: https://github.com/Faugus/faugus-launcher/compare/1.11.8...1.13.9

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
GitHub: https://github.com/NixOS/nixpkgs/pull/479137
base-commit: d2d411eb82a35dd39a6a4747f3a6a9e0d7cba134
