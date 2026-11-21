From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.7.0 -> 2.8.0
Date: Sat, 21 Nov 2026 14:25:29 +0000
Message-ID: <591341.patch.62a423b13e11@nixpkgs.nixlore.dev>
In-Reply-To: <591341@nixpkgs.nixlore.dev>
References: <591341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591341/commits/62a423b13e11266b85fb8024740cf0055c48f2c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index aa58ae27b7d3..08dc30058270 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.7.0";
+  version = "2.8.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lLdTmZCPSFU9GRMABKPXOXuAKO4rkALWF2rPpyMSW2Y=";
+    hash = "sha256-8WPiyrTbPHX5EGFCAqDIKJtzjuUeTDwN9lXltJJbZfc=";
   };
 
   nativeBuildInputs = [
