From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] update hardcoded version
Date: Fri, 03 Apr 2026 22:42:00 +0000
Message-ID: <506425.patch.563d9b4340f3@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/563d9b4340f3ee4356582fca51436f918eafd50a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index d48fd44a6954..859ecf25184e 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,7 +56,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
-          ref: a6994aa05d874c8e7a82b7f884f15698a80bbcb0
+          ref: f279781095705273d97da4a6b5a128866df85ca8
 
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
