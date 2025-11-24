From: "antonjah" <antonjah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ssm: init at 1.0.1
Date: Mon, 24 Nov 2025 09:00:44 +0000
Message-ID: <464502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464502
X-GitHub-Login: antonjah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ssm is a terminal user interface (TUI) for managing SSH connections. It provides an interactive way to select and connect to SSH hosts defined in your ~/.ssh/config file, with support for tmux integration.

This package builds a fully static binary with no runtime dependencies, using Go's pure implementations for networking and user operations.

Homepage: https://github.com/antonjah/ssm

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`. (Go unit tests included and passing)
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (Verified TUI launches and SSH config parsing works)
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464502
base-commit: 63c533b51f6bd6e0a6228ef1c573e424c00ed292
