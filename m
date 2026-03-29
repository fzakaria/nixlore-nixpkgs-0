From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actions/checkout: update github-script action
Date: Sun, 29 Mar 2026 23:57:58 +0000
Message-ID: <504845.patch.26d39b07ac1e@nixpkgs.nixlore.dev>
In-Reply-To: <504845@nixpkgs.nixlore.dev>
References: <504845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504845/commits/26d39b07ac1ee46c3c93c0c01f2cb40899d1a3b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependabot missed this in #441182.

(cherry picked from commit 0535f37693b3c6a1ee54f69c2d34b8348f6535ed)
---
 .github/actions/checkout/action.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 128398e5e02f..ec878ba389f9 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -13,7 +13,7 @@ inputs:
 runs:
   using: composite
   steps:
-    - uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
+    - uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
       env:
         MERGED_SHA: ${{ inputs.merged-as-untrusted-at }}
         TARGET_SHA: ${{ inputs.target-as-trusted-at }}
