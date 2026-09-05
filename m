From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] gl2ps: fix license
Date: Sat, 05 Sep 2026 01:59:43 +0000
Message-ID: <560078.patch.6c362f1b75ce@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078/commits/6c362f1b75ce83e84ba7af2e701331234dd31894
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gl2ps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/gl2ps/package.nix b/pkgs/by-name/gl/gl2ps/package.nix
index b305a15925fc..cc6b49c6473c 100644
--- a/pkgs/by-name/gl/gl2ps/package.nix
+++ b/pkgs/by-name/gl/gl2ps/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://geuz.org/gl2ps";
     description = "OpenGL to PostScript printing library";
     platforms = lib.platforms.all;
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
       raskin
       twhitehead
