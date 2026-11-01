From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scip-go: 0.2.8 -> 0.2.9
Date: Sun, 01 Nov 2026 13:08:32 +0000
Message-ID: <581748.patch.baeaa1571eb7@nixpkgs.nixlore.dev>
In-Reply-To: <581748@nixpkgs.nixlore.dev>
References: <581748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581748/commits/baeaa1571eb714a3faff2bb04f4121a206e13ed7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scip-go/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scip-go/package.nix b/pkgs/by-name/sc/scip-go/package.nix
index 8bcaccdaec83..f1e581d8b82c 100644
--- a/pkgs/by-name/sc/scip-go/package.nix
+++ b/pkgs/by-name/sc/scip-go/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "scip-go";
-  version = "0.2.8";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "scip-code";
     repo = "scip-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xmC0CW7c0OLeUbTrPmV5OLeNI1FLQlRrDOrc8WiMTIs=";
+    hash = "sha256-cl9GwCjysTit5nPG1uivEbz1HDaClFvYRVwutQ4W9AY=";
   };
 
   vendorHash = "sha256-5pQSrYS1SU2cwaWiGcYlVHm2pQIY68Is+F8611wNNXI=";
