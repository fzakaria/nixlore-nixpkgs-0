From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2026-07-21 -> 0-unstable-2026-08-04
Date: Sat, 01 Aug 2026 23:51:22 +0000
Message-ID: <548262.patch.f3ee86f6f29b@nixpkgs.nixlore.dev>
In-Reply-To: <548262@nixpkgs.nixlore.dev>
References: <548262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548262/commits/f3ee86f6f29bf639023cb9269853be347ae7db57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index ec8377aa5112..4053189060e4 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2026-07-21";
+  version = "0-unstable-2026-08-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "e3e057f166f498ebd9997985ab9179a2cde4fc01";
-    hash = "sha256-9Fxftxbph1RynBa29MSgyqh+kom6cZLaXQ3lta0WReQ=";
+    rev = "4268124a74b55ddba69f29dc9858f222c4bd006d";
+    hash = "sha256-abtHTu6CT/WbJ86O6f5mT4LxU5ISC4MPtgP728/sNok=";
     fetchSubmodules = true;
   };
 
