From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pygobject3: 3.58.0 -> 3.58.1
Date: Fri, 06 Nov 2026 17:10:03 +0000
Message-ID: <584091.patch.530139ba3423@nixpkgs.nixlore.dev>
In-Reply-To: <584091@nixpkgs.nixlore.dev>
References: <584091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584091/commits/530139ba342369ffdf5eaca14897f88b948ba5dc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pygobject/-/compare/3.58.0...3.58.1
---
 pkgs/development/python-modules/pygobject/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 9b07757a6da3..425244a6a462 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pygobject";
-  version = "3.58.0";
+  version = "3.58.1";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pygobject/${lib.versions.majorMinor version}/pygobject-${version}.tar.gz";
-    hash = "sha256-RQaGl94//kaEDKNpcF8jEYs0209962P27/B5pnNN3Mo=";
+    hash = "sha256-TIBZit4X+6p3mOAaJdC/Kc4Ql0B4YCagdMXGK7PnnSM=";
   };
 
   depsBuildBuild = [ pkg-config ];
