From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-11-04 -> 0-unstable-2026-11-16
Date: Tue, 17 Nov 2026 14:20:43 +0000
Message-ID: <589531.patch.cfad74f1aa99@nixpkgs.nixlore.dev>
In-Reply-To: <589531@nixpkgs.nixlore.dev>
References: <589531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589531/commits/cfad74f1aa995f58297407368e27b3ae8a7dd833
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 23c5ff514210..5daadd8dfa78 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-11-04";
+  version = "0-unstable-2026-11-16";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "ba514174a445b7c224c93dcacb8f030da219fc76";
-    hash = "sha256-lpNiSVBzh871xPGWafk68TU8VYwXxdq++klJbD4pPkg=";
+    rev = "4569658d24abcbfe6450b49fccacdc48e6d96580";
+    hash = "sha256-IFBtPZdVlUd3D4nwYt0nor8mC0Lhw+Uq/WUygxahC0k=";
   };
 
   makefile = "Makefile";
