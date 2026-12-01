From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-10-09 -> 0-unstable-2026-12-01
Date: Tue, 01 Dec 2026 18:43:10 +0000
Message-ID: <596215.patch.afa1a2823afd@nixpkgs.nixlore.dev>
In-Reply-To: <596215@nixpkgs.nixlore.dev>
References: <596215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596215/commits/afa1a2823afdd16816675b724e64bcef99f11dda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index 81d9614bf19c..5e7f53614d34 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-10-09";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "5f5a07748ce5c239c4118463ce8e6473743d4859";
-    hash = "sha256-KzK+j9vEyL/GFKP0YUM/liXHxl/iI2JcogxarRffPss=";
+    rev = "cbcc82810e126c0fdb6fbae4ecef66bf71ff3dde";
+    hash = "sha256-x2vD7Yga92CTy7i2ERfJchj4HQAWldApbCHZdzQ+4Lw=";
     fetchSubmodules = true;
   };
 
