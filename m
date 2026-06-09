From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2000: 0-unstable-2026-05-22 -> 0-unstable-2026-06-15
Date: Tue, 09 Jun 2026 11:13:08 +0000
Message-ID: <529886.patch.0ad7d436aab8@nixpkgs.nixlore.dev>
In-Reply-To: <529886@nixpkgs.nixlore.dev>
References: <529886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529886/commits/0ad7d436aab877f3699c88c4f99ef1fb305f3b31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mame2000.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame2000.nix b/pkgs/applications/emulators/libretro/cores/mame2000.nix
index 28fe0821ebb6..f8a651a68410 100644
--- a/pkgs/applications/emulators/libretro/cores/mame2000.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame2000.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "mame2000";
-  version = "0-unstable-2026-05-22";
+  version = "0-unstable-2026-06-15";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2000-libretro";
-    rev = "fd0e767bd6378b35b505a04ada2b32bd98ffe8fb";
-    hash = "sha256-gS+fwsJ0/Bel2y2ajI+cSsrKlV5kWlCyOgr/JkJns1o=";
+    rev = "131ae96d72a613451517fa2eca0b598b2b266a94";
+    hash = "sha256-fbOGMebiqckcwPk81YrdSHwti6qrLSxB3qYSY8SEqRs=";
   };
 
   makefile = "Makefile";
