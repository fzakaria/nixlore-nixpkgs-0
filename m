From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.bsnes: 0-unstable-2026-11-06 -> 0-unstable-2026-11-25
Date: Wed, 02 Dec 2026 16:48:47 +0000
Message-ID: <596704.patch.75c4a50b53a6@nixpkgs.nixlore.dev>
In-Reply-To: <596704@nixpkgs.nixlore.dev>
References: <596704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596704/commits/75c4a50b53a67348cfa85ee5fdef68719432f4d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/bsnes.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
index d347b1f1f3dc..de7227ba0487 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "bsnes";
-  version = "0-unstable-2026-11-06";
+  version = "0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "bsnes-libretro";
-    rev = "b51612a74c4ff4b91aa55eb094940d9d848e0e96";
-    hash = "sha256-SWb72E1KiXztOifGHkg3crj7AxJNyghGXsVPQNmRe5E=";
+    rev = "f9344df74b3a6de49996cd4841038443ef595502";
+    hash = "sha256-CKsTB8VWkhob/Ne3eOcQjyqPPcnZbZEDM1c9+dpFdsE=";
   };
 
   makefile = "Makefile";
