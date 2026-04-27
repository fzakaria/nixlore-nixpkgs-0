From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2005: 0-unstable-2026-03-31 -> 0-unstable-2026-04-20
Date: Mon, 27 Apr 2026 07:02:59 +0000
Message-ID: <513888.patch.391938137f0d@nixpkgs.nixlore.dev>
In-Reply-To: <513888@nixpkgs.nixlore.dev>
References: <513888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513888/commits/391938137f0dee9d7053dcacfcacbd6f8e241843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/snes9x2005.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x2005.nix b/pkgs/applications/emulators/libretro/cores/snes9x2005.nix
index 64329ad7e94d..a244b5e2f0f7 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x2005.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x2005.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "snes9x2005" + lib.optionalString withBlarggAPU "-plus";
-  version = "0-unstable-2026-03-31";
+  version = "0-unstable-2026-04-20";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2005";
-    rev = "10519b751ebc800accf4f95cf767e5533d96c97a";
-    hash = "sha256-vMkLEEvuYBCtgWZ2ZxWKLeqFDeLoP1CYa68I8Qg2Dx4=";
+    rev = "b60356971fc9caae02cd0853676dced886a08be7";
+    hash = "sha256-6IuEFyJEoCHluSAXbk5qRTXku1XJCZ6p04BhdjqZqJQ=";
   };
 
   makefile = "Makefile";
