From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mupen64plus: 0-unstable-2026-08-06 -> 0-unstable-2026-09-12
Date: Sun, 20 Sep 2026 00:53:43 +0000
Message-ID: <565094.patch.3317aaf58b2f@nixpkgs.nixlore.dev>
In-Reply-To: <565094@nixpkgs.nixlore.dev>
References: <565094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565094/commits/3317aaf58b2f35f3bbcd030dbe7cfe22ff730c30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
index 26c4c41dde3f..a574d7752673 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
@@ -12,13 +12,13 @@
 }:
 mkLibretroCore {
   core = "mupen64plus-next";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-09-12";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mupen64plus-libretro-nx";
-    rev = "f275caf4b2bfa1e6d1c51636746ea793f3d80320";
-    hash = "sha256-lnX/W6tIOJY7bA7a5KFN3FUYS+o24bsyGSeTCOwubCs=";
+    rev = "6752836de8b224febfd5708444755b77712ac939";
+    hash = "sha256-S1BwZBZi+PyqjH9hfifJONuDEq+V9zhKDW3S+y6Oqmo=";
   };
 
   # Fix for GCC 14
