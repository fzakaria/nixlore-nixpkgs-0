From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox: 0-unstable-2022-07-18 -> 0-unstable-2026-04-20
Date: Mon, 27 Apr 2026 04:32:29 +0000
Message-ID: <513865.patch.001014612510@nixpkgs.nixlore.dev>
In-Reply-To: <513865@nixpkgs.nixlore.dev>
References: <513865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513865/commits/00101461251050f25570b2b063110a00d9ec3c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/dosbox.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dosbox.nix b/pkgs/applications/emulators/libretro/cores/dosbox.nix
index 3dfc236eb0c5..a8f4d16bff88 100644
--- a/pkgs/applications/emulators/libretro/cores/dosbox.nix
+++ b/pkgs/applications/emulators/libretro/cores/dosbox.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox";
-  version = "0-unstable-2022-07-18";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dosbox-libretro";
-    rev = "b7b24262c282c0caef2368c87323ff8c381b3102";
-    hash = "sha256-PG2eElenlEpu0U/NIh53p0uLqewnEdaq6Aoak5E1P3I=";
+    rev = "4024bf0048c261db58ef98cb5e16de291c429f4e";
+    hash = "sha256-sHq4xObXvgpaEnqtjJikN8g/io6FQdZWztifzSGPdH4=";
   };
 
   env.CXXFLAGS = "-std=gnu++11";
