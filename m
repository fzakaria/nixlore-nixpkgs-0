From: "msdone-lwt" <msdone-lwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] folo: 0.6.3 -> 1.9.0
Date: Fri, 05 Jun 2026 14:01:14 +0000
Message-ID: <528438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528438
X-GitHub-Login: msdone-lwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Version number: 0.6.3 -> 1.9.0
- Git tag formatting change: `v${version}` -> `desktop/v${version}`
- Source hash update
- pnpmDeps hash update
- Environment variable updates (API URLs and Firebase configuration)


## Description
Update folo (formerly Follow) from 0.6.3 to 1.9.0.

This major version bump includes:
- Upgraded AI summaries to Kimi model
- Enhanced Obsidian plugin support
- Improved mark-read functionality with batched updates
- Multiple bug fixes for context menus, timeline pagination, and unread badges
- Infrastructure: OTA-backed download delivery

Full changelog: https://github.com/RSSNext/Folo/releases/tag/desktop/v1.9.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [ ] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528438
base-commit: 6b316287bae2ee04c9b93c8c858d930fd07d7338
