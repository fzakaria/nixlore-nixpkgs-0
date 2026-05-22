From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/42] blackvoxel: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:11 +0000
Message-ID: <522846.patch.9cec59430d56@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/9cec59430d56012eb6133f9419a40dff12fc48fd
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackvoxel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blackvoxel/package.nix b/pkgs/by-name/bl/blackvoxel/package.nix
index 24428ad8a363..0bb3f9caf8b3 100644
--- a/pkgs/by-name/bl/blackvoxel/package.nix
+++ b/pkgs/by-name/bl/blackvoxel/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   # data/gui/gametype_back.bmp isn't exactly the official icon but since
   # there is no official icon we use that one
   postBuild = ''
-    convert gui/gametype_back.bmp blackvoxel.png
+    magick gui/gametype_back.bmp blackvoxel.png
   '';
 
   installFlags = [
