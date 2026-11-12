From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirit: 0.19.0 -> 0.20.0
Date: Thu, 12 Nov 2026 04:14:18 +0000
Message-ID: <587016.patch.5e36a73662d9@nixpkgs.nixlore.dev>
In-Reply-To: <587016@nixpkgs.nixlore.dev>
References: <587016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587016/commits/5e36a73662d90b2093cab15b96df1521bc06d87e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirit/package.nix b/pkgs/by-name/sp/spirit/package.nix
index fe6cabed47d7..91f9f0391bb8 100644
--- a/pkgs/by-name/sp/spirit/package.nix
+++ b/pkgs/by-name/sp/spirit/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "spirit";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "spirit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cyB+8B2RF3brBcPnkdk9jnu/qYk+vTv+QSLXhKRi+f0=";
+    hash = "sha256-qHspeLNDyFsUmYM9xyzLk85og7SgfxD14vJcZCGl+34=";
   };
 
-  vendorHash = "sha256-7hELRPyRVsmiCCnoPFZEY4sI/3bWSwzAmPV/kUMgEMI=";
+  vendorHash = "sha256-PgBr1skaAKoCSrt2pxEw3Ffv8GcxZUtsUih8N6kuk2E=";
 
   subPackages = [ "cmd/spirit" ];
 
