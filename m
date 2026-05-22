From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/42] bluej: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:18:59 +0000
Message-ID: <522846.patch.937ebe75e192@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/937ebe75e1922df20e530e533d555f4bc95370f2
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index 8dcee7a0b549..dedc4266e979 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/icons/hicolor/{16x16,32x32,48x48,64x64,128x128,256x256}/apps
 
     for dimension in 16x16 32x32 48x48 64x64 128x128 256x256; do
-      magick convert ./icons/bluej-icon-512-embossed.png -geometry $dimension\
+      magick ./icons/bluej-icon-512-embossed.png -geometry $dimension\
         $out/share/icons/hicolor/$dimension/apps/bluej.png
     done
 
