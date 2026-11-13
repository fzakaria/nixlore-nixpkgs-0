From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deckcraft: 0.17.0 -> 0.18.1
Date: Fri, 13 Nov 2026 16:15:59 +0000
Message-ID: <587750.patch.f374afc67cae@nixpkgs.nixlore.dev>
In-Reply-To: <587750@nixpkgs.nixlore.dev>
References: <587750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587750/commits/f374afc67cae895005d413f98440bd30b9208c53
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deckcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deckcraft/package.nix b/pkgs/by-name/de/deckcraft/package.nix
index 7435088c8de0..cf3be5044d01 100644
--- a/pkgs/by-name/de/deckcraft/package.nix
+++ b/pkgs/by-name/de/deckcraft/package.nix
@@ -36,7 +36,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deckcraft";
-  version = "0.17.0";
+  version = "0.18.1";
 
   __structuredAttrs = true;
 
@@ -49,10 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "deckcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C2rXOAQVTlHUWv/8VctowVyKKETZHc7S/vyAm3Ut20I=";
+    hash = "sha256-nNoZvhnGEFNmh780GtHoQ4jczs65laFRq7+bF4akXTg=";
   };
 
-  cargoHash = "sha256-ik0r3TS3rSmGh/Cg6GeJCfqbN7uRw7voGnKDnWBh/M4=";
+  cargoHash = "sha256-IReMe4glJWfNEoLYLcL1GiahvjUSM60oEV576ATNII0=";
 
   cargoBuildFlags = [
     "--package=deckcraft"
