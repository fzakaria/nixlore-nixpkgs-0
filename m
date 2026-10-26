From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] legcord: 1.3.0 -> 1.3.1
Date: Mon, 26 Oct 2026 13:43:42 +0000
Message-ID: <579221.patch.811e21d639d3@nixpkgs.nixlore.dev>
In-Reply-To: <579221@nixpkgs.nixlore.dev>
References: <579221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579221/commits/811e21d639d34f3889fd9c443665a5172c3b0bb4
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch from electron_43 to electron_44.

Changelog: https://github.com/Legcord/Legcord/releases/tag/v1.3.1

(cherry picked from commit 121b7749b90f209ebdcd116cefc6d3b126af0523)
---
 pkgs/by-name/le/legcord/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index edad0b83b200..e1d400bb78f5 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -6,7 +6,7 @@
   pnpmConfigHook,
   pnpm_10_latest,
   nodejs,
-  electron_43,
+  electron_44,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
@@ -17,17 +17,17 @@
   nix-update-script,
 }:
 let
-  electron = electron_43;
+  electron = electron_44;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "legcord";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "Legcord";
     repo = "Legcord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mjub2OFb5RN4yBwdUk8v6uo/dUeYZ5nELmpPzEFmx2c=";
+    hash = "sha256-6G/x4k6HYmjWyFo11iqAG7MWminaesIODjgjqgs0VpU=";
   };
 
   nativeBuildInputs = [
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10_latest;
     fetcherVersion = 4;
-    hash = "sha256-xBW7D/3Nz/h7VqLqTiVL9dTjXLdNOqfdIlj66iYwuhM=";
+    hash = "sha256-o5Ycy2QHY7GefXDBxvg1J1h4if6yp2+DdGNa5yX4EQQ=";
   };
 
   preBuild = ''
