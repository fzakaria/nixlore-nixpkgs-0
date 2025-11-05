From: "Nikisys" <153714639+Nikisys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Wed, 05 Nov 2025 22:49:00 +0000
Message-ID: <458972.patch.de89173eead5@nixpkgs.nixlore.dev>
In-Reply-To: <458972@nixpkgs.nixlore.dev>
References: <458972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458972/commits/de89173eead5242592a4e88f1da452b1f97d6afc
X-GitHub-Login: Nikisys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunar-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index ecf69f8ae13f..07f4ab7f2a00 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -6,7 +6,7 @@
 }:
 
 appimageTools.wrapType2 rec {
-  pname = "lunarclient-new";
+  pname = "lunarclient";
   version = "3.5.3";
 
   src = fetchurl {
@@ -33,7 +33,7 @@ appimageTools.wrapType2 rec {
     description = "Free Minecraft client with mods, cosmetics, and performance boost";
     homepage = "https://www.lunarclient.com/";
     license = with licenses; [ unfree ];
-    mainProgram = "lunarclient-new";
+    mainProgram = "lunarclient";
     maintainers = with maintainers; [
       Technical27
       surfaceflinger
