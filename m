From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: upgraded to v0.0.25 with new code-cursor support
Date: Fri, 05 Jun 2026 18:29:36 +0000
Message-ID: <528528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528528
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release adds upstream Cursor support and requires packaging updates because upstream now uses pnpm for dependency installation/build orchestration.

Changelog: https://github.com/pingdotgg/t3code/releases/tag/v0.0.25

Automation disclosure: AI assistance was used to prepare this package update and PR description; the resulting package was locally built and smoke-tested.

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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528528
base-commit: 72668fd8a2fbedaea506c56fcb7456125b461018
