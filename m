From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapillary-desktop-uploader: 5.0.3 -> 5.1.1
Date: Sun, 08 Nov 2026 00:59:58 +0000
Message-ID: <584777.patch.13f09e645ea3@nixpkgs.nixlore.dev>
In-Reply-To: <584777@nixpkgs.nixlore.dev>
References: <584777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584777/commits/13f09e645ea3adac0460213947183c7cc30f546d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary-desktop-uploader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
index 7b5c6b92f2fb..c5a1d5f0c155 100644
--- a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
+++ b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mapillary-desktop-uploader";
-  version = "5.0.3";
+  version = "5.1.1";
 
   src = fetchurl {
     url = "https://tools.mapillary.com/uploader/download/mapillary-uploader-${version}.AppImage";
-    hash = "sha256-hpWdfeuhYylO+SFD3BsKI0s/xtObCDd5OcuJ6i/aEuI=";
+    hash = "sha256-DAgR4J/A8LBl7nbLRL8J11UcOiN9ZEyHtXKcjLmkfdE=";
   };
 
   appimageContents = appimageTools.extract {
