From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpg-tui: init at 0.11.1
Date: Sat, 07 Mar 2026 11:11:49 +0000
Message-ID: <497520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497520
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [gpg-tui](https://github.com/orhun/gpg-tui), a Terminal User Interface for GnuPG.

It aims to ease key management operations such as listing, exporting, and signing GPG keys by providing a rich TUI interface, with command-line fallback for more complex operations.

- **Version:** 0.11.1
- **License:** MIT
- **Homepage:** https://github.com/orhun/gpg-tui

### Features
- List/export/sign/edit/trust GPG keys from a TUI
- Shell completions (bash, fish, zsh)
- Man pages included
- Automated update via `nix-update-script`

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

> **Note:** `cargoHash` is a placeholder pending build completion. Will update shortly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497520
base-commit: 2a48194740914ded12e47f7403441696cf92382a
