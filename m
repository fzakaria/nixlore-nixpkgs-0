From: "imApeki" <imApeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] snake: init at 0.1.0
Date: Fri, 13 Mar 2026 18:23:22 +0000
Message-ID: <499637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499637
X-GitHub-Login: imApeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `snake`, a TUI snake game written in Rust.

### Features
- Animated main menu with ASCII art logo
- Persistent highscores (top 5, saved to `highscores.txt`)
- Periodic obstacles that appear and disappear every 30 ticks
- Adaptive field size — adjusts to terminal dimensions
- Square cells (2 terminal columns per logical cell)
- Works with any keyboard layout (QWERTY, ЙЦУКЕН, QWERTZ, AZERTY, etc.)

### Tested
- `nix-build` succeeds, binary runs correctly in terminal

---
`nix run github:imApeki/snake`

### Checklist
- [x] `nixpkgs-fmt` formatted
- [x] `meta.description` does not start with uppercase article
- [x] `meta.license` set
- [x] `meta.mainProgram` set
- [x] Added myself to `maintainer-list.nix`
- [x] Package placed in `pkgs/by-name/sn/snake/`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499637
base-commit: d51b4a4b9507a1c6fef926addbb66767e84e05a9
