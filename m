From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: 2.8.0 -> 2.9.0
Date: Tue, 01 Dec 2026 21:04:50 +0000
Message-ID: <596280.patch.721da2be8bdf@nixpkgs.nixlore.dev>
In-Reply-To: <596280@nixpkgs.nixlore.dev>
References: <596280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596280/commits/721da2be8bdfcfe3cf8d38bf6f5d633b21f38f30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index 08dc30058270..d3a83295d3d3 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vermouth";
-  version = "2.8.0";
+  version = "2.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dekomote";
     repo = "vermouth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8WPiyrTbPHX5EGFCAqDIKJtzjuUeTDwN9lXltJJbZfc=";
+    hash = "sha256-5EZMNeu0CbLetsCTjwf5qXPscCZ10p5HIlSpNFQ63tg=";
   };
 
   nativeBuildInputs = [
