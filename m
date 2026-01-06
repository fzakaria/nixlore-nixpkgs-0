From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2025-12-21 -> 0-unstable-2026-01-01
Date: Tue, 06 Jan 2026 17:42:16 +0000
Message-ID: <477502.patch.be1ce961de8e@nixpkgs.nixlore.dev>
In-Reply-To: <477502@nixpkgs.nixlore.dev>
References: <477502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477502/commits/be1ce961de8eb0092d0890a71eca415e6be62c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame.nix b/pkgs/applications/emulators/libretro/cores/mame.nix
index 7e84b499492a..bfdf1a04af22 100644
--- a/pkgs/applications/emulators/libretro/cores/mame.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2025-12-21";
+  version = "0-unstable-2026-01-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "00cd2b406b2498139980a20145691d6769f83dae";
-    hash = "sha256-CraC2iwAkqRcu5EJQuUckg4Xo+lPTNvhuDgbUDRfKeU=";
+    rev = "b207f9c6fc93b9d21417a9e4424607840c71db6b";
+    hash = "sha256-n9vDYSzij01rRgUc8l763FCLXsFGHIsZxAIZ+N8IBGo=";
     fetchSubmodules = true;
   };
 
