From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] haskellPackages: update various comments and issue references for the benefit of krank
Date: Mon, 22 Sep 2025 00:57:55 +0000
Message-ID: <445108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445108
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[krank](https://github.com/guibou/krank) can be used to generate reports of closed issues that are linked from source code. The idea is that such links indicate related workarounds which can be removed if the issue is closed upstream.

I went through the current report (c.f. [html reports derived from regular krank reports](https://krank.sterni.lv/mirror/nixpkgs/haskell-updates.html)) and:

- Cleaned up overrides for closed issues (in other PRs)
- Added links to current / more up to date issues in case the linked issue was closed but not actually resolved for us.
-  Added `krank:ignore-line` for issues where a closed issue doesn't indicate anything actionable (e.g. if the reference is purely informational or the workaround is for a no longer maintained version of GHC), so that it won't show up in future reports.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445108
base-commit: ffd683af2b3f098bf5a92df4408202cdc4f91c12
