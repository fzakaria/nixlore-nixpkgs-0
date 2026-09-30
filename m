From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mupen64plus: 0-unstable-2026-09-12 -> 0-unstable-2026-10-01
Date: Wed, 30 Sep 2026 00:26:49 +0000
Message-ID: <568440.patch.b23b69515acb@nixpkgs.nixlore.dev>
In-Reply-To: <568440@nixpkgs.nixlore.dev>
References: <568440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568440/commits/b23b69515acb95635860e4aff28f7323596cd08d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
index a574d7752673..fa63cb35f413 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mupen64plus.nix
@@ -12,13 +12,13 @@
 }:
 mkLibretroCore {
   core = "mupen64plus-next";
-  version = "0-unstable-2026-09-12";
+  version = "0-unstable-2026-10-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mupen64plus-libretro-nx";
-    rev = "6752836de8b224febfd5708444755b77712ac939";
-    hash = "sha256-S1BwZBZi+PyqjH9hfifJONuDEq+V9zhKDW3S+y6Oqmo=";
+    rev = "12edd2c74a517ff86dfa8cfc71ad75e4c10486d5";
+    hash = "sha256-QOFpfFmibuO+EvWA/CXar5aMKBZ0hACPVKLNiqElQ3o=";
   };
 
   # Fix for GCC 14
