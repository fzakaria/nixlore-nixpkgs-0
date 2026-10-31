From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo: 32920 -> 34702
Date: Sat, 31 Oct 2026 02:45:01 +0000
Message-ID: <581239.patch.efebe25f8892@nixpkgs.nixlore.dev>
In-Reply-To: <581239@nixpkgs.nixlore.dev>
References: <581239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581239/commits/efebe25f88926f46fa24bd64697393642e17e265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
index febb657065ef..102040d28cf4 100644
--- a/pkgs/by-name/po/pokemmo/package.nix
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (
   finalAttrs:
   {
     pname = "pokemmo";
-    version = "32920"; # https://dl.pokemmo.com/live/current/revision.txt
+    version = "34702"; # https://dl.pokemmo.com/live/current/revision.txt
     __structuredAttrs = true;
     strictDeps = true;
 
@@ -51,7 +51,7 @@ stdenvNoCC.mkDerivation (
       else
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-Client.zip?r=${finalAttrs.version}";
-          hash = "sha256-eFJBIDbpawkRL2Zr3HE41+YY0bqvVCUqzQr0cdj2xM4=";
+          hash = "sha256-H/FYSJGU5OFpaYVH0EJo1xd0xNSx92Q9U7I/QrEE1Ps=";
         };
 
     desktopItems = [
