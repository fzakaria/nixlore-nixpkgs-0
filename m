From: "Yujonpradhananga" <Yujonpradhananga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdf-cli: 2.0 -> 3.0
Date: Sun, 23 Aug 2026 08:23:01 +0000
Message-ID: <555672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555672
X-GitHub-Login: Yujonpradhananga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pdf-cli from 2.0 to 3.0.

Major changes:
- New UI built with Bubble Tea
- Significant performance improvements 
  - Two-tier LRU render cache (in-memory + persistent disk)
  - Background prefetching of neighboring pages
  - Native Kitty graphics transmission (bypasses go-termimg)
  - Zero-cost geometry queries for aspect ratios
  - Faster PNG encoding (BestSpeed)
  - Optimized dark mode rendering (LUT fast path)
  - HiDPI supersampling with memory safety caps

Changelog: https://github.com/Yujonpradhananga/pdf-cli/releases/tag/v.3.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555672
base-commit: 22d122ae3dcb55eb56e18a959d63c52f14ed6ed4
