From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prosystem: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Sat, 04 Apr 2026 03:01:39 +0000
Message-ID: <506479.patch.a4ccefc464f3@nixpkgs.nixlore.dev>
In-Reply-To: <506479@nixpkgs.nixlore.dev>
References: <506479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506479/commits/a4ccefc464f326f3c5d3d5b23ad5fdae75d55f6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/prosystem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/prosystem.nix b/pkgs/applications/emulators/libretro/cores/prosystem.nix
index 4e202e6a2bb3..7bf1b0f32e22 100644
--- a/pkgs/applications/emulators/libretro/cores/prosystem.nix
+++ b/pkgs/applications/emulators/libretro/cores/prosystem.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prosystem";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "prosystem-libretro";
-    rev = "acae250da8d98b8b9707cd499e2a0bf6d8500652";
-    hash = "sha256-AGF3K3meZEEsnzHmMTCsFXBGNvWVELH8a8qET07kP0o=";
+    rev = "980edb381b0bf9ea7992caab24039a537aeb510e";
+    hash = "sha256-uuh5YLKHW5aVe01GH12TqAlSp83s/PF/8Mlw105HIJg=";
   };
 
   makefile = "Makefile";
