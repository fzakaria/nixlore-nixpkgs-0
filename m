From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-code: 2.1.158 -> 2.1.165
Date: Fri, 05 Jun 2026 10:16:37 +0000
Message-ID: <528331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528331
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`manifest.json` refreshed from upstream's release manifest:
https://downloads.claude.ai/claude-code-releases/2.1.165/manifest.json

Supersedes #527751 (which chases 2.1.162 — also stale relative to current upstream).

- Built on platform(s)
  - [x] x86_64-linux (`nix-build -A claude-code` lands `/nix/store/.../claude-code-2.1.165`; `claude --version` → `2.1.165`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality (`claude --version`)
- [x] Fits CONTRIBUTING.md

Changelog: https://github.com/anthropics/claude-code/releases/tag/v2.1.165

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528331
base-commit: a1a3608f1683fd3be43834b8292dd1542d70aee2
