From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wifi-manager: init at 0-unstable-2026-02-16
Date: Mon, 16 Feb 2026 20:14:41 +0000
Message-ID: <491136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491136
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add a new package: `wifi-manager`
- package latest upstream commit from 2026-02-16 (`80f09c6cdc4aa2dc5bc05cd80bc37aca30e5c5a7`)
- wrap GTK application via `wrapGAppsHook4` and include GTK/layer-shell runtime dependencies

## Testing
- [x] `nix-build -A wifi-manager`
- [x] runtime smoke test: `./result/bin/wifi-manager --help`
- [x] runtime smoke test: `./result/bin/wifi-manager --toggle` (returns "No running instance found" without an active daemon)
- [x] runtime smoke test: `timeout 8s ./result/bin/wifi-manager` (process starts and remains running until timeout)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491136
base-commit: 12bb8626e92b2ee000d5e6b8a07c5ed03d5c19b8
