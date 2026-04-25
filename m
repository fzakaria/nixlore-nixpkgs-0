From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mesen: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Sat, 25 Apr 2026 22:09:11 +0000
Message-ID: <513494.patch.f861b5b1c123@nixpkgs.nixlore.dev>
In-Reply-To: <513494@nixpkgs.nixlore.dev>
References: <513494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513494/commits/f861b5b1c123a371e861e7cc18d2f3bfd1acfe03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mesen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mesen.nix b/pkgs/applications/emulators/libretro/cores/mesen.nix
index 08f5bb4142eb..4975d6c2a37d 100644
--- a/pkgs/applications/emulators/libretro/cores/mesen.nix
+++ b/pkgs/applications/emulators/libretro/cores/mesen.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mesen";
-    rev = "4df4d3681e89321cd4e571ee5cacfdef91842566";
-    hash = "sha256-f067kvu+Pp27iJiVAZczg49Qxz9DVPnGw/Hjwi6+a0Y=";
+    rev = "0102910c39ad1a62bc3f784466f3f67ca9eae335";
+    hash = "sha256-fDGG6U+yhpbcvKuSN30F0dM+NCXlPTPULNEqTZTL/Vc=";
   };
 
   makefile = "Makefile";
