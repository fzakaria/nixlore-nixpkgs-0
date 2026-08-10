From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .github/actions/checkout: bump actions/github-script from 8 to 9
Date: Mon, 10 Aug 2026 23:18:46 +0000
Message-ID: <551299.patch.b4627648ae4c@nixpkgs.nixlore.dev>
In-Reply-To: <551299@nixpkgs.nixlore.dev>
References: <551299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551299/commits/b4627648ae4cd41c77a5a7aec8c20a99bde1e6b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 632c05cddc5e6ccfc69bae6526d89a50238bab6b)
---
 .github/actions/checkout/action.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 83995b1cb31c..91cca324fcd4 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -13,7 +13,7 @@ inputs:
 runs:
   using: composite
   steps:
-    - uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
+    - uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
       env:
         MERGED_SHA: ${{ inputs.merged-as-untrusted-at }}
         TARGET_SHA: ${{ inputs.target-as-trusted-at }}
