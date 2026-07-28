From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.desmume2015: 0-unstable-2026-04-20 -> 0-unstable-2026-07-26
Date: Tue, 28 Jul 2026 00:10:47 +0000
Message-ID: <546492.patch.1f522173978e@nixpkgs.nixlore.dev>
In-Reply-To: <546492@nixpkgs.nixlore.dev>
References: <546492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546492/commits/1f522173978e087a56f7fab712be457489871da0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/desmume2015.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/desmume2015.nix b/pkgs/applications/emulators/libretro/cores/desmume2015.nix
index afcf54a597b5..2f7e9cf6af05 100644
--- a/pkgs/applications/emulators/libretro/cores/desmume2015.nix
+++ b/pkgs/applications/emulators/libretro/cores/desmume2015.nix
@@ -10,13 +10,13 @@
 }:
 mkLibretroCore {
   core = "desmume2015";
-  version = "0-unstable-2026-04-20";
+  version = "0-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "desmume2015";
-    rev = "f43dd42aae0816fcc69b2ebaa9299cbfef2ce2cc";
-    hash = "sha256-jozi1aFgrvlBJ2cc+gXRHi1TguzSTz+GC4C3UNMl1D4=";
+    rev = "1cc4f73f85cdf33be8338edb4ac519e5e66abc3b";
+    hash = "sha256-1dYVeNwBMHfa3BTv0vCV6n3TQvDEzQ76N9DTXLuJPmc=";
   };
 
   extraBuildInputs = [
