From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.fceumm: 0-unstable-2026-11-02 -> 0-unstable-2026-11-22
Date: Mon, 23 Nov 2026 20:50:13 +0000
Message-ID: <592255.patch.e83130e873ec@nixpkgs.nixlore.dev>
In-Reply-To: <592255@nixpkgs.nixlore.dev>
References: <592255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592255/commits/e83130e873ec0c8965b3ed3f7c9fdbe4d00348a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/fceumm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
index 5e9824d15b54..78110b5974f6 100644
--- a/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/fceumm.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "fceumm";
-  version = "0-unstable-2026-11-02";
+  version = "0-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-fceumm";
-    rev = "e0f3086a8104f8fbbe49a2615b10401504a9533f";
-    hash = "sha256-38vHpaJj/C6lMo7nplN3vKJCL0tVLsOIM2rNnH+wrK4=";
+    rev = "fb919fb6fa881aaa6279b765d480220579e5c606";
+    hash = "sha256-bK1f76/J0zdwTFlKc2Hs0bETDhT/SZf4E7WfYM6C1cM=";
   };
 
   meta = {
