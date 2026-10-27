From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.rocm-bandwidth-test: remove
Date: Tue, 27 Oct 2026 04:25:06 +0000
Message-ID: <579509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579509
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- Removes `rocmPackages.rocm-bandwidth-test` and adds a `throw` alias
- Upstream retired it during the TheRock 7.x series ([docs](https://rocm.docs.amd.com/projects/rocm_bandwidth_test/en/latest/index.html))
- No updates in nixpkgs since 6.3.3, and nothing depends on it
- Rebuilds: none

### Testing
- nixpkgs-review: no rebuilds

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579509
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
