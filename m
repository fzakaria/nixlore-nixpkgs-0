From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gpsp: 0-unstable-2025-10-07 -> 0-unstable-2025-11-23
Date: Fri, 28 Nov 2025 21:50:13 +0000
Message-ID: <466072.patch.c8adc3026f59@nixpkgs.nixlore.dev>
In-Reply-To: <466072@nixpkgs.nixlore.dev>
References: <466072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466072/commits/c8adc3026f594ea7cb70c4e43f7c4d93a24448b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/gpsp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/gpsp.nix b/pkgs/applications/emulators/libretro/cores/gpsp.nix
index 0b45c6636ce9..5afefc307fd9 100644
--- a/pkgs/applications/emulators/libretro/cores/gpsp.nix
+++ b/pkgs/applications/emulators/libretro/cores/gpsp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "0-unstable-2025-10-07";
+  version = "0-unstable-2025-11-23";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gpsp";
-    rev = "74db5e5c73020626a1118b97d3735b5636d65d9d";
-    hash = "sha256-/tu+g0VDcRIycqxB4TQmDROtrp2PBNKoR4fzdajGeIM=";
+    rev = "6250979f01db3f9ee5ebca179316e1319f017b48";
+    hash = "sha256-PSQiRh/8enFGCYs2AE5SwvZZzJfjMDarw3XW/x0A9qQ=";
   };
 
   makefile = "Makefile";
