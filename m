From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce: 0-unstable-2026-04-11 -> 0-unstable-2026-09-04
Date: Sat, 12 Sep 2026 00:35:51 +0000
Message-ID: <562433.patch.58443976979c@nixpkgs.nixlore.dev>
In-Reply-To: <562433@nixpkgs.nixlore.dev>
References: <562433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562433/commits/58443976979c2a2145e813091202d14a4bd2ca03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index be90baaa2af6..ee0e9440c374 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "0-unstable-2026-04-11";
+  version = "0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-libretro";
-    rev = "ae99235c2139c176c1a8d0fde2957bf701d3cab0";
-    hash = "sha256-3bxKLWivTpCmAPYqu5r7AuwvREXRCndq6JQ4hgd18YU=";
+    rev = "6d6a35eb802e8ff3479f383fff08975842c7376d";
+    hash = "sha256-X1UB/6Qa+57fr0vXOSuepWIwccSYwaoqjchrQmQ3Y1Q=";
   };
 
   makefile = "Makefile";
