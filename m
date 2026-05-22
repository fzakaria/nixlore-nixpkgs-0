From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/42] xnconvert: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:35 +0000
Message-ID: <522846.patch.fdc22d236311@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/fdc22d23631188589ed4b517775cef46ca186064
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnconvert/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xn/xnconvert/package.nix b/pkgs/by-name/xn/xnconvert/package.nix
index 6b62d59f5eed..9a4f040584cb 100644
--- a/pkgs/by-name/xn/xnconvert/package.nix
+++ b/pkgs/by-name/xn/xnconvert/package.nix
@@ -18,7 +18,7 @@ let
         };
       }
       ''
-        convert $src $out
+        magick $src $out
       '';
   desktopItem = (
     makeDesktopItem {
@@ -58,7 +58,7 @@ appimageTools.wrapType2 {
     longDescription = ''
       XnConvert is a fast, powerful and free cross-platform batch image converter.
       It allows to automate editing of your photo collections: you can rotate,
-      convert and compress your images, photos and pictures easily, and apply over
+      magick and compress your images, photos and pictures easily, and apply over
       80 actions (like resize, crop, color adjustments, filter, ...).
       All common picture and graphics formats are supported (JPEG, TIFF, PNG, GIF,
       WebP, PSD, JPEG2000, JPEG-XL, OpenEXR, camera RAW, HEIC, PDF, DNG, CR2).
