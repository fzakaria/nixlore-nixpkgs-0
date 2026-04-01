From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mesen: 0-unstable-2024-10-21 -> 0-unstable-2026-03-31
Date: Wed, 01 Apr 2026 05:48:48 +0000
Message-ID: <505560.patch.eb24d8f9f7da@nixpkgs.nixlore.dev>
In-Reply-To: <505560@nixpkgs.nixlore.dev>
References: <505560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505560/commits/eb24d8f9f7da35472276bf41ec468fe61a2c0e11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mesen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mesen.nix b/pkgs/applications/emulators/libretro/cores/mesen.nix
index 13e0bab8a8ed..08f5bb4142eb 100644
--- a/pkgs/applications/emulators/libretro/cores/mesen.nix
+++ b/pkgs/applications/emulators/libretro/cores/mesen.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mesen";
-    rev = "791c5e8153ee6e29691d45b5df2cf1151ff416f9";
-    hash = "sha256-PEEGJsyT+D/JwBxH2H9OY2MwaGt1i+1kmDZUT6zROic=";
+    rev = "4df4d3681e89321cd4e571ee5cacfdef91842566";
+    hash = "sha256-f067kvu+Pp27iJiVAZczg49Qxz9DVPnGw/Hjwi6+a0Y=";
   };
 
   makefile = "Makefile";
