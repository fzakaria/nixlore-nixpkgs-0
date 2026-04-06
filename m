From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2002: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Mon, 06 Apr 2026 04:57:15 +0000
Message-ID: <507173.patch.ac98319ed149@nixpkgs.nixlore.dev>
In-Reply-To: <507173@nixpkgs.nixlore.dev>
References: <507173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507173/commits/ac98319ed149169d44e5e61d60e9f4483e7de530
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/snes9x2002.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x2002.nix b/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
index 1f76c95869d2..a698c15e200f 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x2002.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2002";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2002";
-    rev = "a0709ec7dcd6de2fbebb43106bd757b649e3b7cf";
-    hash = "sha256-rrMPhXIsQ48fVvjgZgC3xeqm9k9kwe43oZNzs2d/h1Q=";
+    rev = "15826a2afc1474b30c310502b5dbe25c639be59d";
+    hash = "sha256-LVTtpnmZzmKCohFwc74qLMR6cN4ntT/o/OUQOg6mdU0=";
   };
 
   makefile = "Makefile";
