From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] hardcode checkout value
Date: Fri, 03 Apr 2026 22:41:58 +0000
Message-ID: <506425.patch.ed18620b0ea4@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/ed18620b0ea48bffd72d70a0317c13dae55631df
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index df328528c3ca..d48fd44a6954 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,7 +56,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
-          ref: 1d8a939046244fc63f47a314c1d364bc7c2b2b18
+          ref: a6994aa05d874c8e7a82b7f884f15698a80bbcb0
 
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
