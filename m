From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.gflanguages: 0.7.7 -> 0.7.9
Date: Sun, 09 Aug 2026 15:09:59 +0000
Message-ID: <550820.patch.ac9af82f4cfd@nixpkgs.nixlore.dev>
In-Reply-To: <550820@nixpkgs.nixlore.dev>
References: <550820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550820/commits/ac9af82f4cfda17baede53f798b37c026c1020c2
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gflanguages/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index 853498b8f99b..c8f66c3aa8b5 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -9,16 +9,17 @@
   setuptools-scm,
   uharfbuzz,
   youseedee,
+  gfmetadata,
 }:
 
 buildPythonPackage rec {
   pname = "gflanguages";
-  version = "0.7.7";
+  version = "0.7.9";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JR+lmwGhPR/RoskpouNzGOE9kRgvSGgzx5Xa196k0eA=";
+    hash = "sha256-57a0dvGuwGux9fuOnBEoZCnbJ0RQ+T0+5SCUrSro5BE=";
   };
 
   # Relax the dependency on protobuf 3. Other packages in the Google Fonts
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   dependencies = [
     protobuf
     regex
+    gfmetadata
   ];
 
   nativeCheckInputs = [
