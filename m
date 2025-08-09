From: "Majitelll" <romanek.kora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod 2.1.10 to 2.1.12
Date: Sat, 09 Aug 2025 20:20:01 +0000
Message-ID: <432341.patch.4b114555b1ca@nixpkgs.nixlore.dev>
In-Reply-To: <432341@nixpkgs.nixlore.dev>
References: <432341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432341/commits/4b114555b1ca50331ee1ae13a55152e286cd842f
X-GitHub-Login: Majitelll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labymod-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index 1e1df3956bb0..6c6134dbd57a 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,12 +6,12 @@
 
 let
   pname = "labymod-launcher";
-  version = "2.1.10";
+  version = "2.1.12";
 
   src = fetchurl {
     name = "labymod-launcher";
     url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${version}.AppImage";
-    hash = "sha256-yRzk1bish/KBe15rnnbaft3358zSv7WaejdvXAdpEC4=";
+    hash = "sha256-n0ipNxtmVSG/Do5UcFpWhGH+4SO3ZljsUXPW4hYzkZU=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
