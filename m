From: "ltpie123" <ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crush: 0.22.1 -> 0.31.0
Date: Thu, 08 Jan 2026 19:04:00 +0000
Message-ID: <478168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478168
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package update for crush.

Changelog: https://github.com/charmbracelet/crush/releases/tag/v0.31.0

Notable changes in 0.31.0:
- Skills can now be loaded from a general "agents" directory
- Claude Code support removed (to align with Anthropic ToS)
- Various UX improvements and bug fixes

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/478168
base-commit: 86a6e0f91932e72fe2e45bbfdb0735e07ba79fed
