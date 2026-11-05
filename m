From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2026-10-24 -> 0-unstable-2026-11-04
Date: Thu, 05 Nov 2026 14:02:49 +0000
Message-ID: <583623.patch.34b44887b219@nixpkgs.nixlore.dev>
In-Reply-To: <583623@nixpkgs.nixlore.dev>
References: <583623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583623/commits/34b44887b2196b483bd5ad089433a16761bf5f51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/stella.nix b/pkgs/by-name/li/libretroPackages/cores/stella.nix
index 80eef53ff8ee..23c5ff514210 100644
--- a/pkgs/by-name/li/libretroPackages/cores/stella.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2026-10-24";
+  version = "0-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "9a7c60328a94a5a8947c01d7e6efef0a33475b54";
-    hash = "sha256-SXQwHfEEYu0C/6XEQV7ooLVtEXVSc6dCg3lUqCyyUsA=";
+    rev = "ba514174a445b7c224c93dcacb8f030da219fc76";
+    hash = "sha256-lpNiSVBzh871xPGWafk68TU8VYwXxdq++klJbD4pPkg=";
   };
 
   makefile = "Makefile";
