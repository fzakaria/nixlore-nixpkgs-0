From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nxv: 0.7.3 -> 0.7.5
Date: Fri, 11 Dec 2026 08:03:33 +0000
Message-ID: <600672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600672
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `nxv` from `0.7.3` to `0.7.5` (`0.7.4` was tagged upstream without publishing artifacts due to macOS CI runner changes and was immediately superseded by `0.7.5`).

### Highlights
- Security and dependency updates (`rusqlite` 0.44, `quick-xml` 0.42, `zstd` 0.14, plus frontend Tailwind toolchain update)
- Server, CLI, remote backend, and indexer bug fixes and performance optimizations
- Embedded web frontend XSS/rendering fixes, query parsing fixes, and accessibility improvements

Diff: https://github.com/utensils/nxv/compare/v0.7.3...v0.7.5
Changelog: https://github.com/utensils/nxv/blob/v0.7.5/CHANGELOG.md

cc @yzhou216 (co-maintainer)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

The upstream test suite runs in `checkPhase` (106 passed, 5 ignored) and `versionCheckHook` confirms `nxv 0.7.5`. Built and smoke-tested `nxv --version`, `nxv --help`, `nxv completions`, and `nxv skill list` on both `x86_64-linux` and `aarch64-darwin`.

This PR was prepared with AI assistance (Antigravity); the commit carries an `Assisted-by:` trailer. The build and tests were executed and verified on both `x86_64-linux` and `aarch64-darwin` before opening.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600672
base-commit: 853afc3cf1b47e993add5d8de1c1cf9bf5805465
