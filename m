From: "thelolcoder2007" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo: 34995 -> 35119
Date: Sat, 21 Nov 2026 21:29:35 +0000
Message-ID: <591484.patch.1bd079a369d0@nixpkgs.nixlore.dev>
In-Reply-To: <591484@nixpkgs.nixlore.dev>
References: <591484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591484/commits/1bd079a369d0d9b2640b64a2955a6e4b144d9df6
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pokemmo/package.nix b/pkgs/by-name/po/pokemmo/package.nix
index 3eadef43b0c8..275da499e656 100644
--- a/pkgs/by-name/po/pokemmo/package.nix
+++ b/pkgs/by-name/po/pokemmo/package.nix
@@ -38,7 +38,7 @@ stdenvNoCC.mkDerivation (
   finalAttrs:
   {
     pname = "pokemmo";
-    version = "34995"; # https://dl.pokemmo.com/live/current/revision.txt
+    version = "35119"; # https://dl.pokemmo.com/live/current/revision.txt
     __structuredAttrs = true;
     strictDeps = true;
 
@@ -46,12 +46,12 @@ stdenvNoCC.mkDerivation (
       if stdenvNoCC.hostPlatform.isDarwin then
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-v${launcherVersion}.dmg";
-          hash = "sha256-2YUvrV2xaMJiJ3KaefIV/4PRj0b+5KRu5T4Y7bycj5s=";
+          hash = "sha256:16wgkjyfs61ywmpa9r7y8s7x30zz2pr7k6kj4xic4s5ibnnjz1fr";
         }
       else
         fetchurl {
           url = "https://dl.pokemmo.com/PokeMMO-Client.zip?r=${finalAttrs.version}";
-          hash = "sha256-ISbhgKromCslgmU7jWTG2xn8fx+7ZFWTK5eTGdss64s=";
+          hash = "sha256-xPd2yH6Xnl2Ih1oW7OImhXh+2to800BI/Llqx3ouBpA=";
         };
 
     desktopItems = [
