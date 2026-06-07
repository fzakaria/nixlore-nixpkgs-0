From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.lilypad: add GNOME 50 support
Date: Sun, 07 Jun 2026 05:53:20 +0000
Message-ID: <529029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529029
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds GNOME Shell 50 support for the Lilypad top bar manager extension by adding a `"50"` entry to `extensions.json`.

- Reuses the existing version 15 (1.2.2) zip — the extension code is compatible with GNOME 50; only the `shell-version` metadata needed updating
- The upstream repo ([shendrew/Lilypad](https://github.com/shendrew/Lilypad)) already declares GNOME 50 in its `metadata.json` (tagged as 1.2.3)

## Test plan

- [x] `nix build .#gnome50Extensions.lilypad` builds successfully
- [ ] Extension loads without errors in a GNOME 50 session

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529029
base-commit: 26f7554183bae4c4dc750fcd3478d1adae642985
