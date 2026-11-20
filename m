From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scip-go: 0.2.9 -> 0.2.10
Date: Fri, 20 Nov 2026 19:25:42 +0000
Message-ID: <590971.patch.4d62abf0c54f@nixpkgs.nixlore.dev>
In-Reply-To: <590971@nixpkgs.nixlore.dev>
References: <590971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590971/commits/4d62abf0c54fb90238d2df133a4fbce0914cc695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scip-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scip-go/package.nix b/pkgs/by-name/sc/scip-go/package.nix
index f1e581d8b82c..e816d1934f39 100644
--- a/pkgs/by-name/sc/scip-go/package.nix
+++ b/pkgs/by-name/sc/scip-go/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "scip-go";
-  version = "0.2.9";
+  version = "0.2.10";
 
   src = fetchFromGitHub {
     owner = "scip-code";
     repo = "scip-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cl9GwCjysTit5nPG1uivEbz1HDaClFvYRVwutQ4W9AY=";
+    hash = "sha256-/Njx+rYPIZiK0tHMJjZuG02o/1vvukDriytuD7kOawI=";
   };
 
-  vendorHash = "sha256-5pQSrYS1SU2cwaWiGcYlVHm2pQIY68Is+F8611wNNXI=";
+  vendorHash = "sha256-zz0fvED5QBNcexP63J5UF9Yy4xefkHUyLcOIRrpN4IA=";
 
   ldflags = [
     "-s"
