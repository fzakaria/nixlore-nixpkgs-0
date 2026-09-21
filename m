From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2026-09-04 -> 0-unstable-2026-09-20
Date: Mon, 21 Sep 2026 09:30:28 +0000
Message-ID: <565475.patch.2ab427e2be89@nixpkgs.nixlore.dev>
In-Reply-To: <565475@nixpkgs.nixlore.dev>
References: <565475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565475/commits/2ab427e2be895976c739fc74c8a473aa50462bca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
index f5dfd90bbf6d..01f6710487d2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "7a8878f1306f65594c30b7d86dee41d972c2e495";
-    hash = "sha256-DB4FeJa8XiqClxRCw6J3U1d0qJVtYmQ8wnLdRRPLc2w=";
+    rev = "cf2b0e5d1759a0dd143949db238e377d146b83ff";
+    hash = "sha256-K43/8IeLZZ84XazeFeD9EnjqtSlv9rk2/6lMSqh9YMI=";
   };
 
   makefile = "Makefile";
