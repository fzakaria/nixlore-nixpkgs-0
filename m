From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "deno: 2.8.3 -> 2.9.8"
Date: Sat, 28 Nov 2026 05:40:54 +0000
Message-ID: <594454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594454
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke the build on both platforms used by Hydra, and it took down quite a few dependents:
https://hydra.nixos.org/eval/1831934#tabs-now-fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594454
base-commit: 136235c0f87a65ee1978c12f5ee8779acd056afc
