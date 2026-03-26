From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] libretro.prboom: 0-unstable-2026-03-31 -> 0-unstable-2026-04-10
Date: Thu, 26 Mar 2026 05:40:01 +0000
Message-ID: <503601.patch.6ff4a4adfb64@nixpkgs.nixlore.dev>
In-Reply-To: <503601@nixpkgs.nixlore.dev>
References: <503601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503601/commits/6ff4a4adfb64441ec951cacd41f02896efb8e74f
X-GitHub-Login: OpalBolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/prboom.nix b/pkgs/applications/emulators/libretro/cores/prboom.nix
index 9fb515ad317f..6e9cc00e4c9a 100644
--- a/pkgs/applications/emulators/libretro/cores/prboom.nix
+++ b/pkgs/applications/emulators/libretro/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "535b8315e42f22887f36715de3ffc72b34d2dad5";
-    hash = "sha256-aAlGfOcjVB1nOnA+QjVB2VfPX0Ry71QENfxIFdf/L18=";
+    rev = "79d35037b742532e273b82088efad9c5c0af8a6d";
+    hash = "sha256-BR1orEzjT8NQF59uPfHt6WlXwb23bDRnUV8F2itc/HM=";
   };
 
   makefile = "Makefile";
