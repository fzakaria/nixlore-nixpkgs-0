From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2025-05-31 -> 0-unstable-2025-11-17
Date: Mon, 27 Oct 2025 15:53:18 +0000
Message-ID: <456235.patch.25e9f9b357c6@nixpkgs.nixlore.dev>
In-Reply-To: <456235@nixpkgs.nixlore.dev>
References: <456235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456235/commits/25e9f9b357c6eb0d64c4fd724a7ba6890efc4ca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/picodrive.nix b/pkgs/applications/emulators/libretro/cores/picodrive.nix
index 3243a67b17b1..7f47453292b3 100644
--- a/pkgs/applications/emulators/libretro/cores/picodrive.nix
+++ b/pkgs/applications/emulators/libretro/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2025-05-31";
+  version = "0-unstable-2025-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "975cdafb613e84e305f87b43e70d1e19df7e60e0";
-    hash = "sha256-hRM3DtaTVz35QEkUrPoNXHdS7TgazWIFKU1e+jjfigg=";
+    rev = "046e5ff91eb4bfa728e51e01304ff73cf6b4ee96";
+    hash = "sha256-uoUqap7hMg8C2Ouud0UTtkWeZbtga9GVqSipHZK90/s=";
     fetchSubmodules = true;
   };
 
