From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-02-16 -> 0-unstable-2026-02-23
Date: Thu, 26 Feb 2026 12:01:14 +0000
Message-ID: <494347.patch.c921bce42667@nixpkgs.nixlore.dev>
In-Reply-To: <494347@nixpkgs.nixlore.dev>
References: <494347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494347/commits/c921bce42667584ab5b773fa6700eeff5436a202
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/play.nix b/pkgs/applications/emulators/libretro/cores/play.nix
index 080531a78aa1..7bdb0142ac23 100644
--- a/pkgs/applications/emulators/libretro/cores/play.nix
+++ b/pkgs/applications/emulators/libretro/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-02-16";
+  version = "0-unstable-2026-02-23";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "2a125b5d28cb2c02cbd2fdb00ce268581ffca05b";
-    hash = "sha256-tYB2xcIU7O6BizHSSS4CPQMbLsnlHZKqcx26WypWt1E=";
+    rev = "8369490f332bc09d1c8f9e707ee34e01cf13e4cb";
+    hash = "sha256-/cltskT4cJ8/tExSN324JVGVCOhOWrOJg+47RaGR3yE=";
     fetchSubmodules = true;
   };
 
