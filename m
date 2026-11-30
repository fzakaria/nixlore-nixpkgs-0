From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapillary-desktop-uploader: 5.2.0 -> 5.2.2
Date: Mon, 30 Nov 2026 23:38:28 +0000
Message-ID: <595852.patch.a72ba7f6d0db@nixpkgs.nixlore.dev>
In-Reply-To: <595852@nixpkgs.nixlore.dev>
References: <595852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595852/commits/a72ba7f6d0dba9eb5cb5208c20a317107c3fc261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary-desktop-uploader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
index 90fd84e90de6..16dd3c6e172d 100644
--- a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
+++ b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mapillary-desktop-uploader";
-  version = "5.2.0";
+  version = "5.2.2";
 
   src = fetchurl {
     url = "https://tools.mapillary.com/uploader/download/mapillary-uploader-${version}.AppImage";
-    hash = "sha256-ExZJQgayVm6fcLJcER+jiVUw2igTO6ZJHhVyiwNsn4s=";
+    hash = "sha256-3Wc82Iag0v0IKngc/hkle8EdErGT84wCLWJqS0zpwX8=";
   };
 
   appimageContents = appimageTools.extract {
