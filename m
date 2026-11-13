From: "Sergey Makarov" <12733495+SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xtrans: add myself to maintainers
Date: Fri, 13 Nov 2026 23:34:34 +0000
Message-ID: <587893.patch.e484f45cad3f@nixpkgs.nixlore.dev>
In-Reply-To: <587893@nixpkgs.nixlore.dev>
References: <587893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587893/commits/e484f45cad3fc197ceff16d5427df7fdfc0c1f12
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a dependency of fvwm3.

Signed-off-by: Sergey Makarov <12733495+SeTSeR@users.noreply.github.com>
---
 pkgs/by-name/xt/xtrans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xtrans/package.nix b/pkgs/by-name/xt/xtrans/package.nix
index 5f6a4b9b7eaa..c8f82b165a56 100644
--- a/pkgs/by-name/xt/xtrans/package.nix
+++ b/pkgs/by-name/xt/xtrans/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
       x11
       hpndSellVariant
     ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.smakarov ];
     pkgConfigModules = [ "xtrans" ];
     platforms = lib.platforms.unix;
   };
