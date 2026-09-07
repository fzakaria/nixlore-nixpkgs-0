From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2010: 0-unstable-2026-07-03 -> 0-unstable-2026-09-02
Date: Mon, 07 Sep 2026 19:44:43 +0000
Message-ID: <561000.patch.d841d9b71c9a@nixpkgs.nixlore.dev>
In-Reply-To: <561000@nixpkgs.nixlore.dev>
References: <561000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561000/commits/d841d9b71c9a457c391c5e841115c571587df24c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame2010.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
index 99dc2348e644..5742d2d711e4 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "mame2010";
-  version = "0-unstable-2026-07-03";
+  version = "0-unstable-2026-09-02";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame2010-libretro";
-    rev = "484456818393505dd4367e6e4c116c573c04a1ec";
-    hash = "sha256-CstMUeTxOsL419R2kzSK6hDd1okxsbtwMvqjwzSf3bI=";
+    rev = "dff8aadd1c3f38215af3955746d6e19abe0ddcea";
+    hash = "sha256-UfppTEDAnUkV8RzAlbsZIRjYy6Jj2GMWOp3T3lsix68=";
   };
 
   makefile = "Makefile";
