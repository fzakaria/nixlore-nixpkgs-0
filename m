From: "0xeae3f7c0" <0xeae3f7c0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] has: 1.5.0 -> 1.5.2
Date: Fri, 15 Aug 2025 14:17:43 +0000
Message-ID: <433991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433991
X-GitHub-Login: 0xeae3f7c0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated *has* from v1.5.0 to the latest version v1.5.2.

## Changelog
### [v1.5.2](https://github.com/kdabir/has/releases/tag/v1.5.2)
Added tests for --verion, -v, --help, -h

### [v1.5.1](https://github.com/kdabir/has/releases/tag/v1.5.1)
Fixes shellcheck warnings
Refine git clone commands in Dockerfiles
Add more "Build and Compile" tools
Supercharge has with various tools
CI: Upgrade GitHub Actions
Contribution friendly

[Full Changelog: v.1.5.0...v1.5.1](https://github.com/kdabir/has/compare/v.1.5.0...v1.5.1)

## Tests
- Ran `./result/bin/has git curl node` and verified that *has* found both `git` and `curl` and displayed the version number. Whilst `node` displayed an error due to not having it installed on my system.
- Verified that `--version` worked as intended.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/433991
base-commit: bc465bd3655662aa7e4dcd265bdc59e6e34a3bae
