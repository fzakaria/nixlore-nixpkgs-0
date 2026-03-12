From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xjadeo: support darwin
Date: Thu, 12 Mar 2026 09:01:29 +0000
Message-ID: <499190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add a darwin package path for xjadeo using the official macOS dmg releases
- keep the existing source build for linux unchanged
- install `Jadeo.app` and expose `xjadeo`/`xjremote` in `$out/bin`

## Testing
- nix build .#xjadeo
- nix eval .#legacyPackages.aarch64-darwin.xjadeo.meta.mainProgram
- nix eval .#legacyPackages.x86_64-darwin.xjadeo.meta.platforms

The macOS dmg artifacts are published from the official xjadeo download page on SourceForge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499190
base-commit: b9637319b2e3b8061ba416b46cde41bd9f8b4442
