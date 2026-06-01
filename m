From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrlicht: 1.8.4 -> 1.8.5
Date: Mon, 01 Jun 2026 18:16:24 +0000
Message-ID: <526813.patch.f17acca9ebdb@nixpkgs.nixlore.dev>
In-Reply-To: <526813@nixpkgs.nixlore.dev>
References: <526813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526813/commits/f17acca9ebdba957e0737d6b8a7d06b068585111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/irrlicht/common.nix | 4 ++--
 pkgs/development/libraries/irrlicht/mac.nix    | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/irrlicht/common.nix b/pkgs/development/libraries/irrlicht/common.nix
index f330c30fda11..becfde842993 100644
--- a/pkgs/development/libraries/irrlicht/common.nix
+++ b/pkgs/development/libraries/irrlicht/common.nix
@@ -2,10 +2,10 @@
 
 rec {
   pname = "irrlicht";
-  version = "1.8.4";
+  version = "1.8.5";
 
   src = fetchzip {
     url = "mirror://sourceforge/irrlicht/${pname}-${version}.zip";
-    sha256 = "02sq067fn4xpf0lcyb4vqxmm43qg2nxx770bgrl799yymqbvih5f";
+    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
   };
 }
diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
index b99806505961..2d077a2924d8 100644
--- a/pkgs/development/libraries/irrlicht/mac.nix
+++ b/pkgs/development/libraries/irrlicht/mac.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation {
     license = lib.licenses.zlib;
     description = "Open source high performance realtime 3D engine written in C++";
     platforms = lib.platforms.darwin;
+    broken = true;
   };
 }
