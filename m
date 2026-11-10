From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes: 0-unstable-2026-09-19 -> 0-unstable-2026-11-06
Date: Tue, 10 Nov 2026 13:40:12 +0000
Message-ID: <586094.patch.6139ebf0e317@nixpkgs.nixlore.dev>
In-Reply-To: <586094@nixpkgs.nixlore.dev>
References: <586094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586094/commits/6139ebf0e317170f2de10ff5984854f95be82a94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
index 97e91165d724..d347b1f1f3dc 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-libretro";
-    rev = "05439f96121d2b9d7ad7a5fc1f29d7eebdcc8c43";
-    hash = "sha256-ayvg/oBDr2atxRIQuMVcj2XKeQdJe8VeU7aZSqHwz5Q=";
+    rev = "b51612a74c4ff4b91aa55eb094940d9d848e0e96";
+    hash = "sha256-SWb72E1KiXztOifGHkg3crj7AxJNyghGXsVPQNmRe5E=";
   };
 
   makefile = "Makefile";
