From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.fastapi: 0.139.0 -> 0.141.1
Date: Mon, 03 Aug 2026 20:47:09 +0000
Message-ID: <548924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548924
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out of #547607 per review discussion: the bump causes ~1300 rebuilds, so it targets `staging` instead of riding along with the romm init PR.

Commit authored by @gaelj, who found that fastapi 0.139.0 breaks romm at startup; 0.141.1 fixes it. Changelog: https://github.com/fastapi/fastapi/releases

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable: exercised via romm on the branch of #547607
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548924
base-commit: c4c252b91c53120bc3a088c0c80dc6a22b2088f2
