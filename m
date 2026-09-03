From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3.pkgs.pygobject3: 3.56.3 -> 3.58.0
Date: Thu, 03 Sep 2026 11:49:34 +0000
Message-ID: <559510.patch.91e5a7dc45b4@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/91e5a7dc45b4df60d5c253f2672b6e7757832649
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pygobject/-/compare/3.56.3...3.58.0
---
 pkgs/development/python-modules/pygobject/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index c728dbbbd82c..4e4ea2c97bef 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pygobject";
-  version = "3.56.3";
+  version = "3.58.0";
 
   outputs = [
     "out"
@@ -28,7 +28,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor version}/pygobject-${version}.tar.gz";
-    hash = "sha256-EnYOSg49BLbrleBveifjYsgm1WfqYTNzqSwAO2xw0tY=";
+    hash = "sha256-RQaGl94//kaEDKNpcF8jEYs0209962P27/B5pnNN3Mo=";
   };
 
   depsBuildBuild = [ pkg-config ];
