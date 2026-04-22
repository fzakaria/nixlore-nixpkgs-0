From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2002: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Wed, 22 Apr 2026 04:06:54 +0000
Message-ID: <512250.patch.bae44db9b3dd@nixpkgs.nixlore.dev>
In-Reply-To: <512250@nixpkgs.nixlore.dev>
References: <512250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512250/commits/bae44db9b3dd24d8f84acdc6d448fd3042f8b581
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/snes9x2002.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x2002.nix b/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
index a698c15e200f..56c57527c59b 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2002";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2002";
-    rev = "15826a2afc1474b30c310502b5dbe25c639be59d";
-    hash = "sha256-LVTtpnmZzmKCohFwc74qLMR6cN4ntT/o/OUQOg6mdU0=";
+    rev = "39e0d8c6daf4b1b1302eeecfee8309570aeb6a82";
+    hash = "sha256-mOtCZEuXKWQEupWfFfr3Ji6m15zZuOIJ/ieKtrFGsWI=";
   };
 
   makefile = "Makefile";
