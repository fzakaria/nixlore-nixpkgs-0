From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-25.11] {nix,lix}: disable more flaky darwin tests, remove unused boehmgc patch
Date: Thu, 22 Jan 2026 13:46:26 +0000
Message-ID: <482684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482684
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #481478 to release-25.11

**lix**: remove no longer necessary boehmgc-coroutine-sp-fallback.patch
**nix**: disable more flaky darwin tests (replace skip-nix-shell.patch with skip-flaky-darwin-tests.patch)

The following commits from the original PR were skipped as they don't apply to this branch:
- `f11eeec1214a` (nix: use ?full_index=1 with fetchpatch2) - stable branch doesn't have those fetchpatch2 calls
- `3db033dd7ee2` (nixVersions.nix_2_33: fetch patch to fix build with glibc 2.42) - stable branch doesn't have nix_2_33

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482684
base-commit: 3021fdb06c865191056c6d24b2c53000538d8860
