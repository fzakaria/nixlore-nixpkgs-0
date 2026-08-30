From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dolphin: 0-unstable-2026-08-19 -> 0-unstable-2026-08-27
Date: Sun, 30 Aug 2026 16:28:04 +0000
Message-ID: <558098.patch.413bc0c04283@nixpkgs.nixlore.dev>
In-Reply-To: <558098@nixpkgs.nixlore.dev>
References: <558098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558098/commits/413bc0c042835439048e2eb9b317d5ffb8379153
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/dolphin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index 538706303777..9bfeb714b558 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -20,13 +20,13 @@
 }:
 mkLibretroCore {
   core = "dolphin";
-  version = "0-unstable-2026-08-19";
+  version = "0-unstable-2026-08-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dolphin";
-    rev = "1af289bb9e605d6c0f3be4e110b715bbf45e02b3";
-    hash = "sha256-+QfEcPj1Zs7/oBvDkHvZVrT5I9tj4NU5/BrwObWXdk4=";
+    rev = "c16d4254d1341f0fb7d564498cbf3ac7ac236eae";
+    hash = "sha256-F1xoXzyJbdVhvN3RuTsQVZgTAAj4V/cWQ4ilOv61bi0=";
     fetchSubmodules = true;
   };
 
