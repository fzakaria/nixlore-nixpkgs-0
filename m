From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] maintainers: drop KSJ2000
Date: Tue, 25 Nov 2025 18:48:13 +0000
Message-ID: <465018.patch.6b107f73524d@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/6b107f73524d548e1b19963ba34273685d384438
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since March, not reacting to maintainer pings.
---
 maintainers/maintainer-list.nix                  | 6 ------
 pkgs/by-name/dm/dmg2img/package.nix              | 1 -
 pkgs/by-name/du/dumpifs/package.nix              | 1 -
 pkgs/by-name/ha/haiti/package.nix                | 1 -
 pkgs/by-name/lz/lzfse/package.nix                | 1 -
 pkgs/by-name/sp/spider/package.nix               | 1 -
 pkgs/by-name/sr/srec2bin/package.nix             | 1 -
 pkgs/by-name/ue/uefi-firmware-parser/package.nix | 1 -
 pkgs/by-name/un/unyaffs/package.nix              | 1 -
 9 files changed, 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 31b5dffb51b9..69a30f25133d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14158,12 +14158,6 @@
     github = "krzaczek";
     githubId = 5773701;
   };
-  KSJ2000 = {
-    email = "katsho123@outlook.com";
-    name = "KSJ2000";
-    github = "KSJ2000";
-    githubId = 184105270;
-  };
   ktechmidas = {
     email = "daniel@ktechmidas.net";
     github = "ktechmidas";
diff --git a/pkgs/by-name/dm/dmg2img/package.nix b/pkgs/by-name/dm/dmg2img/package.nix
index ff93db42d28e..0ee2a08b5361 100644
--- a/pkgs/by-name/dm/dmg2img/package.nix
+++ b/pkgs/by-name/dm/dmg2img/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Lekensteyn/dmg2img";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "dmg2img";
   };
 })
diff --git a/pkgs/by-name/du/dumpifs/package.nix b/pkgs/by-name/du/dumpifs/package.nix
index 8ad46567fbc2..6966e375bd7c 100644
--- a/pkgs/by-name/du/dumpifs/package.nix
+++ b/pkgs/by-name/du/dumpifs/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool for those who are interested in hacking MIB2 firmware";
     homepage = "https://github.com/askac/dumpifs";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "dumpifs";
   };
 })
diff --git a/pkgs/by-name/ha/haiti/package.nix b/pkgs/by-name/ha/haiti/package.nix
index e060ae0da620..b6719923ecd5 100644
--- a/pkgs/by-name/ha/haiti/package.nix
+++ b/pkgs/by-name/ha/haiti/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/noraj/haiti";
     license = lib.licenses.mit;
     mainProgram = "haiti";
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/lz/lzfse/package.nix b/pkgs/by-name/lz/lzfse/package.nix
index 9facc49afec3..5898dda4a685 100644
--- a/pkgs/by-name/lz/lzfse/package.nix
+++ b/pkgs/by-name/lz/lzfse/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     platforms = lib.platforms.unix;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "lzfse";
   };
 })
diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
index f6a2da6310f6..86e2dc3e1d7a 100644
--- a/pkgs/by-name/sp/spider/package.nix
+++ b/pkgs/by-name/sp/spider/package.nix
@@ -78,7 +78,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "spider";
     maintainers = with lib.maintainers; [
       j-mendez
-      KSJ2000
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/sr/srec2bin/package.nix b/pkgs/by-name/sr/srec2bin/package.nix
index 811399ea5e92..10431ad6b13a 100644
--- a/pkgs/by-name/sr/srec2bin/package.nix
+++ b/pkgs/by-name/sr/srec2bin/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/srec2bin/srec";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "srec2bin";
   };
 })
diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index 2e89ab5bd478..e083241c177c 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -33,7 +33,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/theopolis/uefi-firmware-parser";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "uefi-firmware-parser";
   };
 }
diff --git a/pkgs/by-name/un/unyaffs/package.nix b/pkgs/by-name/un/unyaffs/package.nix
index b5f8e0269ab8..14d9bdc68d39 100644
--- a/pkgs/by-name/un/unyaffs/package.nix
+++ b/pkgs/by-name/un/unyaffs/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/whataday/unyaffs";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ KSJ2000 ];
     mainProgram = "unyaffs";
   };
 })
