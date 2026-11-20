From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x2010: 0-unstable-2026-09-21 -> 0-unstable-2026-11-17
Date: Fri, 20 Nov 2026 12:12:38 +0000
Message-ID: <590835.patch.b658305850d5@nixpkgs.nixlore.dev>
In-Reply-To: <590835@nixpkgs.nixlore.dev>
References: <590835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590835/commits/b658305850d5e30cc81f72e28088bd7e882168e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
index 9b47765a52df..2c2f04386ad7 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x2010.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "snes9x2010";
-  version = "0-unstable-2026-09-21";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "snes9x2010";
-    rev = "fe690dd321fa5a46b5234a2bde089d2518c62b0e";
-    hash = "sha256-OdGb5tZ5bfcncruGKFBdEgbp44qGeXTI2qIEsq5H9Ck=";
+    rev = "82904a95e9bab2c3e63395e4b9ece8fdca8b785d";
+    hash = "sha256-UqN5uH22kvhPVByacyBxm00n7m+sc0VZHcHDWT5gRuU=";
   };
 
   makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 src.rev}" ];
