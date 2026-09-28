From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/doc: clarify conditions for nixpkgs-merge-bot
Date: Mon, 28 Sep 2026 01:18:22 +0000
Message-ID: <567711.patch.003d9343203b@nixpkgs.nixlore.dev>
In-Reply-To: <567711@nixpkgs.nixlore.dev>
References: <567711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567711/commits/003d9343203ba56a92e5502f0345cc00a8bbfdcd
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes it clear that the user must be a maintainer *on the targeted
branch* (as opposed to on master, for example).  The distinction is
relevant for backported PRs.

This mirrors the same caveat present in CONTRIBUTING.md.
---
 ci/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/README.md b/ci/README.md
index dfdf736ae711..7971dfb33260 100644
--- a/ci/README.md
+++ b/ci/README.md
@@ -50,7 +50,7 @@ To ensure security and a focused utility, the bot adheres to specific limitation
   - opened by a [committer][@NixOS/nixpkgs-committers].
   - opened by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/).
 - The user attempting to merge is a member of [@NixOS/nixpkgs-maintainers].
-- The user attempting to merge is a maintainer of all packages touched by the PR.
+- The user attempting to merge is a maintainer of all packages touched by the PR on the targeted branch.
 - No [committer][@NixOS/nixpkgs-committers] has an outstanding "changes requested" review.
   These block both the merge queue and auto-merge, so the bot refuses to merge until the review is addressed or dismissed.
 
