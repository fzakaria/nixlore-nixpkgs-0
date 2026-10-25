From: "TMLoew" <TMLoew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.canvasapi: init at 3.6.0
Date: Sun, 25 Oct 2026 13:38:29 +0000
Message-ID: <578802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578802
X-GitHub-Login: TMLoew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [canvasapi](https://github.com/ucfopen/canvasapi), a Python wrapper for the Instructure Canvas LMS REST API (MIT, maintained by UCF Open). It isn't in nixpkgs yet. I use it for a personal Canvas CLI/MCP tool and will maintain it.

Also adds myself to `maintainer-list.nix` (separate commit).

The package fetches the source from the GitHub release tag, so the upstream test suite is available. It runs with `pytestCheckHook` + `requests-mock`: 1112 tests pass.

AI disclosure: the package expression, commits and this description were drafted with Claude Code (Claude Opus 5.5). I reviewed the diff and verified the build and test results myself. Both commits carry an `Assisted-by:` trailer.

Built and reviewed on aarch64-darwin so far. I'll build it on my NixOS machine (x86_64-linux) and tick that box once it passes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578802
base-commit: 12bd5de301d4e97f2970004eecde038ed17e856e
