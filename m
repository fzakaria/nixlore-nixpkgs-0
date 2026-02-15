From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] peon-ping: init at 1.8.1
Date: Sun, 15 Feb 2026 16:43:21 +0000
Message-ID: <490742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490742
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add [peon-ping](https://github.com/PeonPing/peon-ping), a notification sound player for AI coding agents (Claude Code, Cursor, Codex, etc.). It plays game character voice lines and sends desktop/mobile notifications when agents need your attention.

The package installs the core `peon` CLI with its shell completions (bash, fish). Sound packs are not bundled and must be installed separately by the user — see the project README for details.

## Things I am not sure about / things to discuss

- Sound packs are deliberately excluded. They contain audio from gaming franchises (Warcraft, StarCraft, etc.) with unclear redistribution licensing, and are better managed at runtime (e.g. via a home-manager module or the built-in `peon update` command).

## Checklist

- [x] Built on `x86_64-linux`
- [x] Tested binary execution (`peon status` works)
- [x] Formatted with `nix fmt`
- [x] Shell completions (bash, fish) included

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490742
base-commit: 3aa54ebaaeaa79c6f46447c21cdf9558100cde28
