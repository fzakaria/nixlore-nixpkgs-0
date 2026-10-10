From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prboom: 0-unstable-2026-09-28 -> 0-unstable-2026-10-18
Date: Sat, 10 Oct 2026 15:56:07 +0000
Message-ID: <572529.patch.bb205362de26@nixpkgs.nixlore.dev>
In-Reply-To: <572529@nixpkgs.nixlore.dev>
References: <572529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572529/commits/bb205362de2606ba4465f5f6a14b319093b21a7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/prboom.nix b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
index d7374d35b858..caebb20bcb62 100644
--- a/pkgs/by-name/li/libretroPackages/cores/prboom.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2026-09-28";
+  version = "0-unstable-2026-10-18";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "e5db549b6c85fc500b3a559efe2dc00870521c5d";
-    hash = "sha256-UodAMvRuHGIfAUHLi0DCXT2ZPe4UfI7t+0bv15pkpIs=";
+    rev = "4849268e7342494193f2bbf2d0128a751cf58da7";
+    hash = "sha256-1U3GBLISNCeRJkM5fQQ6dRhfw3vzK6ZIFf3S/fxdPZc=";
   };
 
   makefile = "Makefile";
