From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo: 34702 -> 34995
Date: Wed, 11 Nov 2026 17:54:39 +0000
Message-ID: <586827.patch.7e53ab5b722a@nixpkgs.nixlore.dev>
In-Reply-To: <586827@nixpkgs.nixlore.dev>
References: <586827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586827/commits/7e53ab5b722a1f55df0f83774ee6eccc5c361a0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
index 102040d28cf4..3eadef43b0c8 100644
--- a/pkgs/by-name/po/pokemmo/package.nix
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (
   finalAttrs:
   {
     pname = "pokemmo";
-    version = "34702"; # https://dl.pokemmo.com/live/current/revision.txt
+    version = "34995"; # https://dl.pokemmo.com/live/current/revision.txt
     __structuredAttrs = true;
     strictDeps = true;
 
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation (
       else
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-Client.zip?r=${finalAttrs.version}";
-          hash = "sha256-H/FYSJGU5OFpaYVH0EJo1xd0xNSx92Q9U7I/QrEE1Ps=";
+          hash = "sha256-ISbhgKromCslgmU7jWTG2xn8fx+7ZFWTK5eTGdss64s=";
         };
 
     desktopItems = [
