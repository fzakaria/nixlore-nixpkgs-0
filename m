From: "DayVil" <DayVil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mealie: 3.9.2 -> 3.11.0
Date: Fri, 06 Mar 2026 12:52:28 +0000
Message-ID: <497207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497207
X-GitHub-Login: DayVil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates mealie from 3.9.2 to 3.11.0. Changelog: https://github.com/mealie-recipes/mealie/releases/tag/v3.11.0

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

## Summary of changes

- 3.9.2 → 3.11.0 (skips 3.10.x patch releases)
- Switched from python3Packages to python312Packages. Mealie enforces requires-python = ">=3.12,<3.13"
- Added freezegun as a new dependency (pinned upstream in 3.10.0: mealie-recipes/mealie#6991)
- Removed stale # pgsql optional-dependencies comment on psycopg2
- Updated setuptools minimum version constraint to >=82.0.0
- Updated frontend yarn offline cache hash

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497207
base-commit: be6da2a1832bf52f9a8d4f96da86b2f9f751d98e
