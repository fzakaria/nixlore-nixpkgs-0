From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.virtualjaguar: 0-unstable-2026-05-01 -> 0-unstable-2026-05-09
Date: Sat, 09 May 2026 18:34:22 +0000
Message-ID: <518467.patch.088ecfbd8d56@nixpkgs.nixlore.dev>
In-Reply-To: <518467@nixpkgs.nixlore.dev>
References: <518467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518467/commits/088ecfbd8d5694f1a26a949ff8de8ba327daf005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/emulators/libretro/cores/virtualjaguar.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
index d33c0938c749..642318609d7b 100644
--- a/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
+++ b/pkgs/applications/emulators/libretro/cores/virtualjaguar.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "virtualjaguar";
-  version = "0-unstable-2026-05-01";
+  version = "0-unstable-2026-05-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
-    rev = "e04f953915731c15f5f9cb9b8ae44630c901f23f";
-    hash = "sha256-jjF3vyVuxViyZP1wbxZduBhURYylGdS3BKxzKnPBm7Q=";
+    rev = "18828045f76a803206ebffc9b8d57842287b7552";
+    hash = "sha256-lHQsApSoZNvyTp6D3lOBHyLCQ321cirUVXZRHXvIdP4=";
   };
 
   makefile = "Makefile";
