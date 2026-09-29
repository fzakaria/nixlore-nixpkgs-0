From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Tue, 29 Sep 2026 15:29:43 +0000
Message-ID: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

- **0.32.2 -> 0.34.0**
  - Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.34.0
  - Diff: https://github.com/trailbaseio/trailbase/compare/v0.32.2...v0.34.0
- **0.34.0 -> 0.34.1**
  - Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.34.1
  - Diff: https://github.com/trailbaseio/trailbase/compare/v0.34.0...v0.34.1
- **0.34.1 -> 0.35.7**
  - Changelog: https://github.com/trailbaseio/trailbase/releases/tag/v0.35.7
  - Diff: https://github.com/trailbaseio/trailbase/compare/v0.34.1...v0.35.7
- use proper version in CLI message (requires the `git describe` format, else program fails to start)
- build python library from trailbase source

Supersedes and closes https://github.com/NixOS/nixpkgs/pull/567264
Supersedes and closes https://github.com/NixOS/nixpkgs/pull/560351

## Things done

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568299
base-commit: c4c014be3b806b6689d50eee089c3d0c4b7e1236
