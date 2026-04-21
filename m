From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/57] libretro.tic80: 0-unstable-2024-05-13 -> 0-unstable-2026-04-20
Date: Tue, 21 Apr 2026 08:55:48 +0000
Message-ID: <512029.patch.4a5130b0c2d4@nixpkgs.nixlore.dev>
In-Reply-To: <512029@nixpkgs.nixlore.dev>
References: <512029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512029/commits/4a5130b0c2d4ed015f61d1fc6b278b9697d22ea6
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/tic80.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/tic80.nix b/pkgs/applications/emulators/libretro/cores/tic80.nix
index 08bf0bd95696..e0cb68c76cf1 100644
--- a/pkgs/applications/emulators/libretro/cores/tic80.nix
+++ b/pkgs/applications/emulators/libretro/cores/tic80.nix
@@ -7,13 +7,13 @@
 }:
 mkLibretroCore {
   core = "tic80";
-  version = "0-unstable-2024-05-13";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "tic-80";
-    rev = "6412f72d0f4725c153ce3d245729b829e713542e";
-    hash = "sha256-RFp8sTSRwD+cgW3EYk3nBeY+zVKgZVQI5mjtfe2a64Q=";
+    rev = "cef5c5be6658106c9ca7a98b3e9a1e5e2ff30888";
+    hash = "sha256-rjfdqCf4CFZnTpaHcW3wVNc6cphr9GEpJAp541aW3PQ=";
     fetchSubmodules = true;
   };
 
