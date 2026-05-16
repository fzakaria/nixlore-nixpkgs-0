From: "DraconDev" <DraconDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tiles-tui-file-manager: init at 14.61.0
Date: Sat, 16 May 2026 10:35:49 +0000
Message-ID: <520803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520803
X-GitHub-Login: DraconDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## tiles-tui-file-manager: init at 14.61.0

Add tiles-tui-file-manager to nixpkgs: a dual-pane TUI file manager built in Rust.

### Features
- Vim-style navigation with dual-pane file manager
- Built-in text editor with syntax highlighting (syntect)
- Git integration (commit history, diffs, staging)
- SSH remote browsing
- System monitoring
- Smart terminal tab spawning (Konsole, Kitty, Wezterm)
- Auto-save, drag-and-drop, fuzzy search, breadcrumb path editing

### Package Details
- Uses `cargoLock = { lockFile = ./Cargo.lock; }` to pin Rust dependencies
- `cargoHash` set to placeholder; will be updated by nixpkgs maintainers at merge time

### Note
- `cargoHash` placeholder must be replaced with actual hash via `nix-build` after PR is reviewed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520803
base-commit: 8c4ba88c8e3348c6074d2e1a066d3b6e201b8858
