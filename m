From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] tests
Date: Fri, 03 Apr 2026 22:41:55 +0000
Message-ID: <506425.patch.1855fa73bdfd@nixpkgs.nixlore.dev>
In-Reply-To: <506425@nixpkgs.nixlore.dev>
References: <506425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506425/commits/1855fa73bdfdeddc4b9dc7332cb83e121871e158
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 2 ++
 .github/workflows/eval.yml  | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index cf9cb9f5fe91..d3a1be1cca4b 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,6 +56,8 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: .github/actions
+          ref: 1d8a939046244fc63f47a314c1d364bc7c2b2b18
+
       - name: Checkout the merge commit
         uses: ./.github/actions/checkout
         with:
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index 5fcdc81d273a..0f3147d77df2 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -36,7 +36,7 @@ defaults:
 
 jobs:
   versions:
-    if: inputs.testVersions
+    if: false
     runs-on: ubuntu-slim
     outputs:
       versions: ${{ steps.versions.outputs.versions }}
