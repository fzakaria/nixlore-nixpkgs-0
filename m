From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pokemini: 0-unstable-2026-04-20 -> 0-unstable-2026-07-31
Date: Sat, 01 Aug 2026 07:16:28 +0000
Message-ID: <547987.patch.cb50f515eb72@nixpkgs.nixlore.dev>
In-Reply-To: <547987@nixpkgs.nixlore.dev>
References: <547987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547987/commits/cb50f515eb72aab83a69efeb1fb79271b25b0e0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/pokemini.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/pokemini.nix b/pkgs/applications/emulators/libretro/cores/pokemini.nix
index 7148b40ec13f..c23b86b4a056 100644
--- a/pkgs/applications/emulators/libretro/cores/pokemini.nix
+++ b/pkgs/applications/emulators/libretro/cores/pokemini.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "pokemini";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-31";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "PokeMini";
-    rev = "bb009b1379ad15f1514f20ca7cbf710b4af42b3e";
-    hash = "sha256-iXHUk0gWciJCKfbfIa2pOBPIOeKg1yRahNKesLRC8v8=";
+    rev = "132111b76343559860532a1ccc094f93f1ed5650";
+    hash = "sha256-Gyany/aEzDlhLM/zowsOU8LLI4FdWEQ83B+mxHX56UI=";
   };
 
   makefile = "Makefile";
