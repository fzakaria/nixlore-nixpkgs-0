From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/42] ddd: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:13 +0000
Message-ID: <522846.patch.09a882939757@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/09a882939757672e0d79eb65dd2867829e8184a0
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddd/package.nix b/pkgs/by-name/dd/ddd/package.nix
index e870f0d26220..b0a976ac18fd 100644
--- a/pkgs/by-name/dd/ddd/package.nix
+++ b/pkgs/by-name/dd/ddd/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     mv $out/bin/dddexe $out/bin/ddd
-    convert icons/ddd.xbm ddd.png
+    magick icons/ddd.xbm ddd.png
     install -D ddd.png $out/share/icons/hicolor/48x48/apps/ddd.png
   '';
 
