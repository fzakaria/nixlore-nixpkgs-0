From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] actions/checkout: update input descriptions
Date: Thu, 28 Aug 2025 05:03:50 +0000
Message-ID: <437784.patch.135ab63e1422@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/135ab63e1422fba4af1d33d227af1f216aaba9e0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fb32eb0f296812da443357eafaa350031de431d7 we moved the checked-out
worktrees into a `nixpkgs` directory. Update the input descriptions to
reflect this.

(cherry picked from commit c25dd6c655c0ce5d605ba255c9dde53fd1c9ec59)
---
 .github/actions/checkout/action.yml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 868d832bf8f3..6009cd121c1e 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -4,9 +4,9 @@ description: 'Checkout into trusted / untrusted / pinned folders consistently.'
 
 inputs:
   merged-as-untrusted-at:
-    description: "Whether and which SHA to checkout for the merge commit in the ./untrusted folder."
+    description: "Whether and which SHA to checkout for the merge commit in the ./nixpkgs/untrusted folder."
   target-as-trusted-at:
-    description: "Whether and which SHA to checkout for the target commit in the ./trusted folder."
+    description: "Whether and which SHA to checkout for the target commit in the ./nixpkgs/trusted folder."
 
 runs:
   using: composite
