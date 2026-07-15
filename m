From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: support aarch64-darwin
Date: Wed, 15 Jul 2026 19:42:38 +0000
Message-ID: <542339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542339
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add **aarch64-darwin** Beeper Desktop from the arm64 mac zip (`unzip` + `Beeper Desktop.app` wrapper)
- Rebased onto current master (4.3.73) using the Darwin hash prepared by @zh4ngx

## Test plan
- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A beeper` on aarch64-darwin — builds and installs
- [x] Darwin zip hash verified: `sha256-79T3pPLEt+tQQ2xoC3XBAI/xpxMdnY11qSmVA2VFiVw=`
- [x] CI eval/lint green (darwin rebuild 1, linux 0)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542339
base-commit: 0c57bb12426cdf87fcea5791106fda922f16cd58
