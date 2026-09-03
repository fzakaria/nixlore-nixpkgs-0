From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.meteor: 0-unstable-2026-07-22 -> 0-unstable-2026-09-03
Date: Thu, 03 Sep 2026 14:58:42 +0000
Message-ID: <559545.patch.b353eaa2086c@nixpkgs.nixlore.dev>
In-Reply-To: <559545@nixpkgs.nixlore.dev>
References: <559545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559545/commits/b353eaa2086ca8d8e703dc94e0268c9408e7ab48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/meteor.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/meteor.nix b/pkgs/by-name/li/libretroPackages/cores/meteor.nix
index 0333afa5a061..25d28baf1143 100644
--- a/pkgs/by-name/li/libretroPackages/cores/meteor.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/meteor.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "meteor";
-  version = "0-unstable-2026-07-22";
+  version = "0-unstable-2026-09-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "meteor-libretro";
-    rev = "94226aded4afbcd3bd1bad69277db7a2fae64a4a";
-    hash = "sha256-OpAq3Yjzm3qtj+P71Kx36980PTx01lloNEq0CXbJeIc=";
+    rev = "9ea6c358eae6acd1a346647d96b832ccaffad0aa";
+    hash = "sha256-FjKvitl2KCVMyLcrUbjPhJS6E/nFY1hQj29ZI7ubjdg=";
   };
 
   makefile = "Makefile";
