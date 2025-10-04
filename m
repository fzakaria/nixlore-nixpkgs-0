From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moxnotify: init at 0.1.0
Date: Sat, 04 Oct 2025 02:08:30 +0000
Message-ID: <448405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448405
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds moxnotify, a feature-rich hardware-accelerated keyboard driven Wayland notification daemon.

### Demo

https://github.com/user-attachments/assets/1996d46c-85cc-4d47-bcf1-5088a58d2192

Features:
- VI bindings for keyboard navigation
- Per-notification configuration
- FreeDesktop Desktop Notifications Specification compliance
- Hardware acceleration via Vulkan
- Sound support via PipeWire
- Notification history
- Lua-based configuration

The package builds both the daemon (`moxnotify`) and control utility (`moxctl`) from the Rust workspace.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] For non-Linux: Is sandbox = true set in nix.conf? (See Nix manual)
- [x] Tested, as applicable:
  - [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have been tested with the latest nixpkgs-review version
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] 24.05 Release Notes (or backporting 23.11 Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [x] (New packages) Added a release notes entry with name, version, and short description
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Additional context

This notification daemon is designed for Wayland compositors and provides modern features like hardware acceleration and comprehensive keyboard control. It's a good alternative to mako or dunst for users who want more advanced notification management.

Based on PR #448384 (maintainer update realsnick -> logger).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448405
base-commit: 2e5b70b2fdb83bb3e4fdf788e67de431a17a6363
