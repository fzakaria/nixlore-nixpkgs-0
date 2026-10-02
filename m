From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.beetle-pce: 0-unstable-2026-09-04 -> 0-unstable-2026-09-26
Date: Fri, 02 Oct 2026 07:31:45 +0000
Message-ID: <569330.patch.0ef221866013@nixpkgs.nixlore.dev>
In-Reply-To: <569330@nixpkgs.nixlore.dev>
References: <569330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569330/commits/0ef2218660138e71c34aa364301fda6f84771d97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index ee0e9440c374..b1d3d7392535 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mednafen-pce";
-  version = "0-unstable-2026-09-04";
+  version = "0-unstable-2026-09-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "beetle-pce-libretro";
-    rev = "6d6a35eb802e8ff3479f383fff08975842c7376d";
-    hash = "sha256-X1UB/6Qa+57fr0vXOSuepWIwccSYwaoqjchrQmQ3Y1Q=";
+    rev = "b96c11e095b6a40a412d2da02766ae1c3f4fd539";
+    hash = "sha256-yT1hWeqOcV1O20sn5r9bV6XL9TDePyokt23jymsQ6T0=";
   };
 
   makefile = "Makefile";
