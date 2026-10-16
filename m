From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-09-24 -> 0-unstable-2026-10-09
Date: Fri, 16 Oct 2026 09:24:14 +0000
Message-ID: <574776.patch.8a2b37eabfd2@nixpkgs.nixlore.dev>
In-Reply-To: <574776@nixpkgs.nixlore.dev>
References: <574776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574776/commits/8a2b37eabfd27222f35c3c3b9bf6f32a2c6a29e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index db08deea0c95..81d9614bf19c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-09-24";
+  version = "0-unstable-2026-10-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "9069f39340f2d2b1795df8e71bb1d3d0fbc76598";
-    hash = "sha256-mZMddr5uaJusRKkFet2c0/M//FOnx1hFB92Ios84RVI=";
+    rev = "5f5a07748ce5c239c4118463ce8e6473743d4859";
+    hash = "sha256-KzK+j9vEyL/GFKP0YUM/liXHxl/iI2JcogxarRffPss=";
     fetchSubmodules = true;
   };
 
