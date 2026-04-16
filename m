From: "eduardofuncao" <eduardofuncao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] <deprecated> pam-db: init at 0.4.0-beta
Date: Thu, 16 Apr 2026 15:06:35 +0000
Message-ID: <510617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510617
X-GitHub-Login: eduardofuncao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add pam](https://github.com/eduardofuncao/pam) — a minimal CLI tool for managing and executing SQL queries across multiple databases (PostgreSQL, MySQL, SQLite, Oracle, SQL Server, ClickHouse, Firebird, DuckDB).

Features:
- TUI with keyboard-driven navigation (vim-style keybindings)
- Query library: save, organize, and reuse queries
- In-place cell editing and row deletion from results
- Export to CSV, JSON, SQL, Markdown, HTML
- Shell completions for bash, zsh, fish

## Testing

- [x] `nix-build -A squix` succeeds
- [x] `./result/bin/squix --version` outputs correct version
- [x] Formatted with `nixfmt`

Add a :+1: reaction to [this comment](https://github.com/NixOS/nixpkgs/issues/374361) if you'd like this package in nixpkgs.

---

This package was manually tested on `x86_64-linux` (NixOS).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510617
base-commit: bef71e77b714542dc9a3fa61c5b4c12886cca7e4
