From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapillary-desktop-uploader: 5.1.1 -> 5.2.0
Date: Fri, 20 Nov 2026 09:41:36 +0000
Message-ID: <590783.patch.fc6daf008e30@nixpkgs.nixlore.dev>
In-Reply-To: <590783@nixpkgs.nixlore.dev>
References: <590783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590783/commits/fc6daf008e30e47319e19239c12770f850500971
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapillary-desktop-uploader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
index c5a1d5f0c155..90fd84e90de6 100644
--- a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
+++ b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mapillary-desktop-uploader";
-  version = "5.1.1";
+  version = "5.2.0";
 
   src = fetchurl {
     url = "https://tools.mapillary.com/uploader/download/mapillary-uploader-${version}.AppImage";
-    hash = "sha256-DAgR4J/A8LBl7nbLRL8J11UcOiN9ZEyHtXKcjLmkfdE=";
+    hash = "sha256-ExZJQgayVm6fcLJcER+jiVUw2igTO6ZJHhVyiwNsn4s=";
   };
 
   appimageContents = appimageTools.extract {
