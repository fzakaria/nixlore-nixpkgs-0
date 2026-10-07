From: "Minhyeok Lee" <135730548+constkarma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] d2coding: 1.3.2 -> 1.4.0
Date: Wed, 07 Oct 2026 05:07:34 +0000
Message-ID: <571178.patch.9a3243378956@nixpkgs.nixlore.dev>
In-Reply-To: <571178@nixpkgs.nixlore.dev>
References: <571178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571178/commits/9a3243378956d5134730430f402140866d70f72d
X-GitHub-Login: constkarma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2coding/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/d2/d2coding/package.nix b/pkgs/by-name/d2/d2coding/package.nix
index 9acfb035ddc5..dc3a84adb15a 100644
--- a/pkgs/by-name/d2/d2coding/package.nix
+++ b/pkgs/by-name/d2/d2coding/package.nix
@@ -5,17 +5,17 @@
 }:
 
 let
-  version = "1.3.2";
-  releaseDate = "20180524";
+  version = "1.4.0";
+  releaseDate = "20261003";
 in
 stdenvNoCC.mkDerivation {
   pname = "d2codingfont";
   inherit version;
 
   src = fetchzip {
-    url = "https://github.com/naver/d2codingfont/releases/download/VER${version}/D2Coding-Ver${version}-${releaseDate}.zip";
+    url = "https://github.com/naver/d2-coding-font/releases/download/VER${version}/D2Coding-Ver${version}-${releaseDate}.zip";
     stripRoot = false;
-    hash = "sha256-iC6iaUSVg4zt3wVFJUU4HEeswuKDOTFsAxq/0gRiOCA=";
+    hash = "sha256-+kzLE7laRUheaEN+54DoAvkX4YC8Wv7NZva4T7kf2mo=";
   };
 
   installPhase = ''
@@ -35,9 +35,11 @@ stdenvNoCC.mkDerivation {
       Since version 1.3, D2Coding font is officially supported by the font
       creator, with symbols for Powerline.
     '';
-    homepage = "https://github.com/naver/d2codingfont";
+    homepage = "https://github.com/naver/d2-coding-font";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      constkarma
+    ];
   };
 }
