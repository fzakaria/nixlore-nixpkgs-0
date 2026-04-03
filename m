From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] hardcode 2a12492940b0fac2e4fcabaad8c014c4b5456a73
Date: Fri, 03 Apr 2026 22:42:02 +0000
Message-ID: <506425.patch.25138f0ab8ac@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/25138f0ab8ac48d2c7bc48362c60da91351b1fad
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 859ecf25184e..9f1713ae8767 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,7 +56,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
-          ref: f279781095705273d97da4a6b5a128866df85ca8
+          ref: 2a12492940b0fac2e4fcabaad8c014c4b5456a73
 
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
