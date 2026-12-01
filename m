From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fbneo: 0-unstable-2026-11-21 -> 0-unstable-2026-11-30
Date: Tue, 01 Dec 2026 18:45:33 +0000
Message-ID: <596219.patch.c8adf0c96248@nixpkgs.nixlore.dev>
In-Reply-To: <596219@nixpkgs.nixlore.dev>
References: <596219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596219/commits/c8adf0c962482ec8f980d5e806ca776473d4c1e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fbneo.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
index db1e4b551252..13e42434fc36 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fbneo.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fbneo";
-  version = "0-unstable-2026-11-21";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "fbneo";
-    rev = "2cfc5f304fe8b1db65e464efaa50fa46f273c472";
-    hash = "sha256-Pcf1t/eLZHNm0+onuIzLh85TAfYkNpacloDV0AoUYjY=";
+    rev = "20acf9f515c7e3f6efa48c10b5dd5b180db709af";
+    hash = "sha256-XLtRSGqkHddIA5hPeOGbeBtGW+wqpnTLyypUon0pbQc=";
   };
 
   makefile = "Makefile";
