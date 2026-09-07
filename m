From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.play: 0-unstable-2026-08-11 -> 0-unstable-2026-09-03
Date: Mon, 07 Sep 2026 08:49:22 +0000
Message-ID: <560809.patch.92c8a8f9353d@nixpkgs.nixlore.dev>
In-Reply-To: <560809@nixpkgs.nixlore.dev>
References: <560809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560809/commits/92c8a8f9353d341bae1a0f67c457d8c7990764c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/play.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/play.nix b/pkgs/by-name/li/libretroPackages/cores/play.nix
index bb1531805713..1e55cd2d5a14 100644
--- a/pkgs/by-name/li/libretroPackages/cores/play.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/play.nix
@@ -14,13 +14,13 @@
 }:
 mkLibretroCore {
   core = "play";
-  version = "0-unstable-2026-08-11";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "jpd002";
     repo = "Play-";
-    rev = "04bde0df87ee7c0e2f0151b51bb2cc22c88541da";
-    hash = "sha256-D9GDf3/y6Et93IRUL4V7o7jBhiSHKGCJDpDbIicDHy4=";
+    rev = "83700b2c31e593bc94e845b4b31b797be84dda59";
+    hash = "sha256-2N8s1ltgey4UNJ2cVntcCF0GJp7KIoovw5oRPAyl9q8=";
     fetchSubmodules = true;
   };
 
