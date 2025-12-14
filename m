From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quickemu: 4.9.7 -> 4.9.7-unstable-2025-12-10
Date: Sun, 14 Dec 2025 14:47:54 +0000
Message-ID: <470750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470750
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes many bugs, especially related to windows guests.
Most important (for me at least):
- Issue: https://github.com/quickemu-project/quickemu/issues/1475
	- PR: https://github.com/quickemu-project/quickemu/pull/1745
But furthermore:
- Issue: https://github.com/quickemu-project/quickemu/issues/1622
	- PR: https://github.com/quickemu-project/quickemu/pull/1743
- Issue: https://github.com/quickemu-project/quickemu/issues/1621
	- PR: https://github.com/quickemu-project/quickemu/pull/1626
- Issue: https://github.com/quickemu-project/quickemu/issues/413
	- PR: https://github.com/quickemu-project/quickemu/pull/1579

quickemu has not tagged a new version in quite some time and guides users to "just use the current commit". See
https://github.com/quickemu-project/quickemu/issues/1698 for more information.

Initially, I just wanted to implement the PR important to me as a patch. However, since many other in my view quite important fixes got introduced since the last version release, I believe adding them all as single patches is not good for maintainability and just using the current upstream version is better.

All 67 commits since version 4.9.7 can be viewed here: https://github.com/quickemu-project/quickemu/compare/4.9.7...master with many more fixes, that I did not list here but are also important.

I tested creating a new Windows 11 25H2 VM and everything worked as expecting, with the installation bug being fixed.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/470750
base-commit: 86e183448d9341556b8d28fc1f31ddb2bf4368d6
