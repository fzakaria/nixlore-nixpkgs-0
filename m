From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-ide: 2.3.7 -> 2.3.10
Date: Fri, 06 Mar 2026 12:29:14 +0000
Message-ID: <497202.patch.c821e3a3fe1d@nixpkgs.nixlore.dev>
In-Reply-To: <497202@nixpkgs.nixlore.dev>
References: <497202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497202/commits/c821e3a3fe1d5c5dc55413035b0ee9710eae5f57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index eedb324cdc63..04ecee1207ff 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "arduino-ide";
-  version = "2.3.7";
+  version = "2.3.10";
 
   src = fetchurl {
     url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_Linux_64bit.AppImage";
-    hash = "sha256-m4RYtjJMZ01M1qwKc70Gkey9QLQ4Gk59rwpunm4TY2g=";
+    hash = "sha256-echZChdEwiDXLL7Q6pHG4qf0WUKSaZsvszZOvXE81WY=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
