From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-lynx: 0-unstable-2025-05-10 -> 0-unstable-2026-03-31
Date: Fri, 03 Apr 2026 10:23:24 +0000
Message-ID: <506261.patch.e4b6d45d6cf8@nixpkgs.nixlore.dev>
In-Reply-To: <506261@nixpkgs.nixlore.dev>
References: <506261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506261/commits/e4b6d45d6cf803521545fa2a58e8ae0027e5bdbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/beetle-lynx.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix b/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
index 6ef4d3d666b1..b76bb0deadbf 100644
--- a/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
+++ b/pkgs/applications/emulators/libretro/cores/beetle-lynx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-lynx";
-  version = "0-unstable-2025-05-10";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-lynx-libretro";
-    rev = "efd1797c7aa5a83c354507b1b61ac24222ebaa58";
-    hash = "sha256-K+VZYqNl3G1eE7dSlfmZFCoS5bKIyGSNNu2i737bKnM=";
+    rev = "40226b7b4fdd2604aa817fb7ded895b665282e25";
+    hash = "sha256-HjqNFfx4e1+DPq05Ii3scNocMn2FLA/LcI1vfT3TUes=";
   };
 
   makefile = "Makefile";
