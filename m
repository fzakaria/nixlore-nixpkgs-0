From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] libretro.bsnes: 0-unstable-2025-07-18 -> 0-unstable-2025-09-19
Date: Fri, 26 Sep 2025 09:32:16 +0000
Message-ID: <446288.patch.9d3091ae492d@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/9d3091ae492d193a582368c579a8adb45cf39fdf
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/bsnes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/bsnes.nix b/pkgs/applications/emulators/libretro/cores/bsnes.nix
index 44aecb2f192b..da11c307f260 100644
--- a/pkgs/applications/emulators/libretro/cores/bsnes.nix
+++ b/pkgs/applications/emulators/libretro/cores/bsnes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "0-unstable-2025-07-11";
+  version = "0-unstable-2025-09-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-libretro";
-    rev = "df64459ea3a6c3e6e112f81c56d1426074a78d2f";
-    hash = "sha256-eW9283UcE1wpP/dh/FYZ/oJwVgAefubnfcvQLTABB0k=";
+    rev = "aeb76d7dc33c1f136db43d65ba9622c14e81b0fa";
+    hash = "sha256-DpCG+DyeSCMdAF+TGB6zSRp/fttoyw9eCXy8PLvRjaY=";
   };
 
   makefile = "Makefile";
