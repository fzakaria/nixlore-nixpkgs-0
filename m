From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sheets: init at 0.1.0
Date: Sat, 04 Apr 2026 22:34:45 +0000
Message-ID: <506773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506773
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [sheets](https://github.com/maaslalani/sheets), a terminal based spreadsheet tool with vim-like keybindings for navigating, editing CSV files.

### Things done

- [x] Built on `x86_64-linux`
- [x] `nix-build -A sheets`
- [x] Tested via `nix-shell -p sheets --run 'sheets --help'`
- [x] Checked formatting with `nixfmt`
- [x] Added to `pkgs/by-name/sh/sheets/package.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506773
base-commit: acf7ae578589bb8bdd6f9273141d7053fed84bed
