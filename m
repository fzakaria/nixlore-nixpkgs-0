From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.basemap: fix build
Date: Sat, 27 Sep 2025 07:28:25 +0000
Message-ID: <446560.patch.58ba29eb7990@nixpkgs.nixlore.dev>
In-Reply-To: <446560@nixpkgs.nixlore.dev>
References: <446560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446560/commits/58ba29eb7990d9ba9454a7d6f051ab551489bbe5
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/basemap/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/basemap/default.nix b/pkgs/development/python-modules/basemap/default.nix
index f344cd5eab94..8bafd07f952f 100644
--- a/pkgs/development/python-modules/basemap/default.nix
+++ b/pkgs/development/python-modules/basemap/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
     hash = "sha256-1T1FTcR99KbpqiYzrd2r5h1wTcygBEU7BLZXZ8uMthU=";
   };
 
-  sourceRoot = "${src.name}/packages/basemap";
-
   nativeBuildInputs = [
     cython
     geos
@@ -65,7 +63,7 @@ buildPythonPackage rec {
     longDescription = ''
       An add-on toolkit for matplotlib that lets you plot data on map projections with
       coastlines, lakes, rivers and political boundaries. See
-      http://matplotlib.github.com/basemap/users/examples.html for examples of what it can do.
+      https://matplotlib.org/basemap/stable/users/examples.html for examples of what it can do.
     '';
     teams = [ teams.geospatial ];
     license = with licenses; [
