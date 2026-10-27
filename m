From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.rocprof-trace-decoder: take comgr and runtime from scope
Date: Tue, 27 Oct 2026 04:25:18 +0000
Message-ID: <579513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579513
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- `rocprof-trace-decoder` took `rocm-comgr` and `rocm-runtime` from the top-level `rocmPackages`
- So the per-arch scopes (`rocmPackages.gfx906`, …) and `rocmPackages_10` built it against the default set
- Now it takes them from its own scope
- The default `rocmPackages.rocprof-trace-decoder` derivation is unchanged
- Found while checking the split

### Testing
- nixpkgs-review: no rebuilds

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579513
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
