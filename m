From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.np2kai: 0-unstable-2026-01-19 -> 0-unstable-2026-01-31
Date: Sat, 31 Jan 2026 04:13:51 +0000
Message-ID: <485552.patch.5096a1cde364@nixpkgs.nixlore.dev>
In-Reply-To: <485552@nixpkgs.nixlore.dev>
References: <485552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485552/commits/5096a1cde364693800658d25ad89643049ec889d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/np2kai.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/np2kai.nix b/pkgs/applications/emulators/libretro/cores/np2kai.nix
index 7f2c4c501b3a..a13fe9275eed 100644
--- a/pkgs/applications/emulators/libretro/cores/np2kai.nix
+++ b/pkgs/applications/emulators/libretro/cores/np2kai.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "np2kai";
-  version = "0-unstable-2026-01-19";
+  version = "0-unstable-2026-01-31";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "e2138c44ea539b36b2d1fc17b70c14fcedfd9784";
-    hash = "sha256-59u8UWk2KNtZNAUcMql0BaCY+VtDs7GssrQRbXbqB3c=";
+    rev = "696c03b5d2cc6d67450b62276fb945d791fa6be1";
+    hash = "sha256-usaQl1q9U+Qwe/ZxOyrDxTUr1ifbPljQrxRc7uoQWLA=";
     fetchSubmodules = true;
   };
 
