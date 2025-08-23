From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Attempt to fix staging revert
Date: Sat, 23 Aug 2025 13:08:45 +0000
Message-ID: <436191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436191
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially reapply "Merge remote-tracking branch 'origin/master' into staging-next"

This reverts commit 106b1418bc30cbae35addcb643a883e22de9573b. This partially re-applys commit 28cafe5795ca21bd902bba7ce83cd4909a26c7b7

---

It seems that a chunk of work got lost, during an attempted staging fix.

This PR is probably not the correct way to fix it, because it just reverts and loses commit information. It may serve as a starting point and for validation. Putting it in draft for now.

Process:

- Reverted commit 106b1418bc30cbae35addcb643a883e22de9573b
- Discarded everything with merge conflicts

---

This was discovered during https://github.com/NixOS/nixpkgs/pull/435690

---
GitHub: https://github.com/NixOS/nixpkgs/pull/436191
base-commit: 364698930f0a1aab184de5f50e753816af0296fb
