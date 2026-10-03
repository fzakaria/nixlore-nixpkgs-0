From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.vice-x128: 0-unstable-2026-09-22 -> 0-unstable-2026-10-03
Date: Sat, 03 Oct 2026 15:54:26 +0000
Message-ID: <569879.patch.e942341506fb@nixpkgs.nixlore.dev>
In-Reply-To: <569879@nixpkgs.nixlore.dev>
References: <569879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569879/commits/e942341506fb061b3fb3c09e151be4ac6b575fa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/vice.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/vice.nix b/pkgs/by-name/li/libretroPackages/cores/vice.nix
index 9ed19fedc926..1d3d70329373 100644
--- a/pkgs/by-name/li/libretroPackages/cores/vice.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/vice.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "vice-${type}";
-  version = "0-unstable-2026-09-22";
+  version = "0-unstable-2026-10-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "vice-libretro";
-    rev = "9d7983826ea792f6cce7fdfe6c09488129c6f886";
-    hash = "sha256-+052OnC/iPMI09vcP5XTTxnQuwBgDmZ6Ua/d9AEQjUY=";
+    rev = "f63b56688f3133a2bb17499db9eebb7ab81df5f5";
+    hash = "sha256-c0p/id/imkmau/9X6MwomjBSBZ1sbYqv8sJ8NpJuz+g=";
   };
 
   makefile = "Makefile";
