From: "wvhulle" <wvhulle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] konsole-theme-nu, journald-notify-nu: init at 0.1.0
Date: Mon, 28 Jul 2025 13:46:29 +0000
Message-ID: <429095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429095
X-GitHub-Login: wvhulle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `konsole-theme-nu`: A nushell package for switching Konsole color profiles
- Add `journald-notify-nu`: A nushell package for converting systemd journal entries to desktop notifications

Both packages follow nixpkgs by-name structure and include proper metadata with maintainer information.

## Test plan
- [x] Built packages successfully with `nix-build -A konsole-theme-nu`
- [x] Packages follow nixpkgs naming conventions
- [x] Code formatted with `nix fmt`
- [x] Proper license and maintainer metadata included
- [x] Linux platforms specified appropriately

🤖 Generated with [Claude Code](https://claude.ai/code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429095
base-commit: 8f2561f533db835ac6ae97830b959b6deb5fe048
