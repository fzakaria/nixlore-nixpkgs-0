From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: 1.15.13 -> 1.16.0
Date: Fri, 05 Jun 2026 10:31:38 +0000
Message-ID: <528339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528339
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Diff: https://github.com/anomalyco/opencode/compare/v1.15.13...v1.16.0

- Built on platform(s)
  - [x] x86_64-linux (`nix-build -A opencode` lands `/nix/store/.../opencode-1.16.0`; `opencode --version` reports 1.16.0)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin (skipped — `meta.platforms = aarch64-darwin, linux-x86_64, aarch64-linux`)
  - [ ] aarch64-darwin
- [x] Tested basic functionality
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528339
base-commit: a1a3608f1683fd3be43834b8292dd1542d70aee2
