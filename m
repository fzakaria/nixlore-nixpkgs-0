From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libxrender: add myself to maintainers
Date: Fri, 13 Nov 2026 23:34:33 +0000
Message-ID: <587893.patch.46608ee91aef@nixpkgs.nixlore.dev>
In-Reply-To: <587893@nixpkgs.nixlore.dev>
References: <587893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587893/commits/46608ee91aefbf77c733f5df1da74edc8b0aacb1
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of fvwm3.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/li/libxrender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxrender/package.nix b/pkgs/by-name/li/libxrender/package.nix
index c60e5ddc6e30..0fb02effe419 100644
--- a/pkgs/by-name/li/libxrender/package.nix
+++ b/pkgs/by-name/li/libxrender/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Xlib library for the Render Extension to the X11 protocol";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxrender";
     license = lib.licenses.hpndSellVariant;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.smakarov ];
     pkgConfigModules = [ "xrender" ];
     platforms = lib.platforms.unix;
   };
