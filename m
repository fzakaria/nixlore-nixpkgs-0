From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ide: 2.3.10 -> 2.3.11
Date: Fri, 13 Nov 2026 01:35:16 +0000
Message-ID: <587462.patch.5d9561e7d6fe@nixpkgs.nixlore.dev>
In-Reply-To: <587462@nixpkgs.nixlore.dev>
References: <587462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587462/commits/5d9561e7d6fe6b23525e8fbea60dd195c350db5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 8494a6b2d2ab..61b09f1af5e7 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -7,10 +7,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "arduino-ide";
-  version = "2.3.10";
+  version = "2.3.11";
   src = fetchurl {
     url = "https://github.com/arduino/arduino-ide/releases/download/${finalAttrs.version}/arduino-ide_${finalAttrs.version}_Linux_64bit.AppImage";
-    hash = "sha256-echZChdEwiDXLL7Q6pHG4qf0WUKSaZsvszZOvXE81WY=";
+    hash = "sha256-8kP4+JTr7FDL3w5N7MTzHdFvIiVCUN5iQ+q4Dtg9OpA=";
   };
 
   extraInstallCommands = ''
