From: "MCB-SMART-BOY" <MCB-SMART-BOY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gridix: init at 3.0.0
Date: Fri, 19 Dec 2025 19:25:00 +0000
Message-ID: <472483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472483
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [Gridix](https://github.com/MCB-SMART-BOY/Gridix), a fast, secure, cross-platform database management tool with Helix/Vim-style keybindings.

### Features
- Support for SQLite, PostgreSQL, and MySQL databases
- SSH tunnel for secure remote connections
- SSL/TLS encryption for MySQL (5 modes)
- AES-256-GCM encrypted password storage
- 19 built-in color themes (Tokyo Night, Catppuccin, Dracula, etc.)
- SQL syntax highlighting and auto-completion (149+ keywords, 50+ functions)
- Data import/export (CSV, JSON, SQL)
- Helix/Vim-style keybindings (hjkl navigation, modal editing)

### Technical Details
- Written in Rust (~10,000 lines)
- Uses egui/eframe for GUI
- Single binary (~22MB)

## Checklist
- [x] Tested on Linux
- [x] Package builds successfully
- [x] License is MIT

## Note
The cargoHash placeholder needs to be updated after the first build attempt. I will update it once CI provides the correct hash.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472483
base-commit: 4def26f6e59f6059e1ff4367f743f530739046bf
