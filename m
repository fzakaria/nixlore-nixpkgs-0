From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] element-{web,desktop}: 1.12.3 -> 1.12.6
Date: Wed, 26 Nov 2025 21:08:56 +0000
Message-ID: <465374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465374
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes `element-web`:
- https://github.com/element-hq/element-web/releases/tag/v1.12.4
- https://github.com/element-hq/element-web/releases/tag/v1.12.5
- https://github.com/element-hq/element-web/releases/tag/v1.12.6

Changelog `element-web`:
- https://github.com/element-hq/element-web/compare/v1.12.3...v1.12.6

Release notes `element-desktop`:
- https://github.com/element-hq/element-desktop/releases/tag/v1.12.4
- https://github.com/element-hq/element-desktop/releases/tag/v1.12.5
- https://github.com/element-hq/element-desktop/releases/tag/v1.12.6

Changelog `element-desktop`:
- https://github.com/element-hq/element-desktop/compare/v1.12.3...v1.12.6

Needs a fix to add the `shared-components` dependency since https://github.com/element-hq/element-web/commit/e883b05206129857aa00ca726252e10a0eb05cf9 introduced a `link:` dependency that we need to fetch as well.
`fetchYarnDeps` in `fixup.js` only supports `file:` dependencies.
See: https://github.com/NixOS/nixpkgs/blob/7c05114ab1077b3e4309129c6bdfd416bb309890/pkgs/build-support/node/fetch-yarn-deps/fixup.js#L18

Co-authored-by: @akshaymankar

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
GitHub: https://github.com/NixOS/nixpkgs/pull/465374
base-commit: 245a15fa7bdd00e280a31faff39e39ef5ab060fb
