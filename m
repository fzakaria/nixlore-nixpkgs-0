From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nxengine: 0-unstable-2026-04-09 -> 0-unstable-2026-08-22
Date: Thu, 27 Aug 2026 03:23:44 +0000
Message-ID: <556903.patch.2705082f7ffa@nixpkgs.nixlore.dev>
In-Reply-To: <556903@nixpkgs.nixlore.dev>
References: <556903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556903/commits/2705082f7ffaee598fdf2e82b576c0575723a11c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/nxengine.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/nxengine.nix b/pkgs/applications/emulators/libretro/cores/nxengine.nix
index d35837fca6fd..8c983c65afac 100644
--- a/pkgs/applications/emulators/libretro/cores/nxengine.nix
+++ b/pkgs/applications/emulators/libretro/cores/nxengine.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nxengine";
-  version = "0-unstable-2026-04-09";
+  version = "0-unstable-2026-08-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nxengine-libretro";
-    rev = "a1c45fd4d045333f4ea523e556469b545be82b0a";
-    hash = "sha256-v7mUr4GeNc/bOe4gQvtPns4/uLA+r7UFGavDdtBNj6E=";
+    rev = "fd1c0686f8b4c0aea9b5addbc077e3ad7da23bb7";
+    hash = "sha256-auignLadG47leMeN6XqIVzs1KEJ+LwLpHO/8ZC+46po=";
   };
 
   makefile = "Makefile";
