From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-ngp: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Mon, 27 Apr 2026 04:58:35 +0000
Message-ID: <513869.patch.4275aa5d8b92@nixpkgs.nixlore.dev>
In-Reply-To: <513869@nixpkgs.nixlore.dev>
References: <513869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513869/commits/4275aa5d8b9212405246e490cc4d3a4b71153cc5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-ngp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-ngp.nix b/pkgs/applications/emulators/libretro/cores/beetle-ngp.nix
index 273d19668bfb..b90d833ab114 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-ngp.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-ngp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-ngp";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-ngp-libretro";
-    rev = "9abe025fa14a4835a9a4e14a09893520dd3019dc";
-    hash = "sha256-s/4koTwwgeEUYknpaNruY1l03ZGYSUy8KVxD/hiGs8Q=";
+    rev = "0c81ce8991a47aac5d0a7d1ae53de75bc7ddf847";
+    hash = "sha256-+HGzNSkM0bs8DoBCZ3FqxoqjBSwnKvK7K38341vUYco=";
   };
 
   makefile = "Makefile";
