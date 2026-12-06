From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shapely: remove oldest-supported-numpy
Date: Sun, 06 Dec 2026 21:15:10 +0000
Message-ID: <598461.patch.708dfb3597e4@nixpkgs.nixlore.dev>
In-Reply-To: <598461@nixpkgs.nixlore.dev>
References: <598461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598461/commits/708dfb3597e4bdae72cb3da93e4a9a1afe88e347
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shapely/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index e6abd85b74ae..d2b3dff6dbcf 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -12,8 +12,9 @@
 
   # runtime deps
   geos,
+
+  # build and runtime
   numpy,
-  oldest-supported-numpy,
 }:
 
 buildPythonPackage rec {
@@ -45,7 +46,6 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    oldest-supported-numpy
     geos
   ];
 
