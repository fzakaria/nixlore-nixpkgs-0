From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] torchcodec: add libdrm for ROCm 10
Date: Tue, 27 Oct 2026 04:25:15 +0000
Message-ID: <579512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579512
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of splitting #573885 (`rocmPackages: 7.2.4 -> 10.1`) into smaller PRs, as asked in its review.

- With ROCm 10, rocm-smi's config.cmake runs `pkg_check_modules(libdrm)`
- torchcodec doesn't use `torch.cxxdev`, so it adds libdrm itself
- Rebuilds the ROCm torchcodec only

### Testing
- nixpkgs-review: no rebuilds in the default package set

---
🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579512
base-commit: 42dd2cc57dfd657762acf172013e5af63cdedae7
