From: "FazalAAli" <FazalAAli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.lilypad: add GNOME 50 support
Date: Sun, 07 Jun 2026 05:53:45 +0000
Message-ID: <529031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529031
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #529029 to release-26.05.

## Summary

Adds GNOME Shell 50 support for the Lilypad top bar manager extension.

- Reuses the existing version 15 (1.2.2) zip — extension code is compatible with GNOME 50; only the `shell-version` metadata needed updating
- Upstream repo already declares GNOME 50 in its metadata.json

## Test plan

- [ ] `nix build .#gnome50Extensions.lilypad` builds successfully
- [ ] Extension loads without errors in a GNOME 50 session

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529031
base-commit: df6e2e3060cd5e82cc015a668470d103bd76421b
