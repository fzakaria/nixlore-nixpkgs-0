From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] hardcode
Date: Fri, 03 Apr 2026 22:42:04 +0000
Message-ID: <506425.patch.457c4853d4fe@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/457c4853d4fe65e54be6267ff3e99a97ab61d038
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 9f1713ae8767..319a4cb48e0f 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,7 +56,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
-          ref: 2a12492940b0fac2e4fcabaad8c014c4b5456a73
+          ref: 62ff2f068d71b535c75a944d4080ba41134319f6
 
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
