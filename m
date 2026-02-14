From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.wazeroutecalculator: 0.15 -> 0.16
Date: Sat, 14 Feb 2026 19:07:18 +0000
Message-ID: <490474.patch.cb0f077cd734@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/cb0f077cd73497cc90cc56fca60c1e0c93e7ad77
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 .../python-modules/wazeroutecalculator/default.nix         | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/wazeroutecalculator/default.nix b/pkgs/development/python-modules/wazeroutecalculator/default.nix
index b4eb85e24db0..4422fe278211 100644
--- a/pkgs/development/python-modules/wazeroutecalculator/default.nix
+++ b/pkgs/development/python-modules/wazeroutecalculator/default.nix
@@ -7,13 +7,12 @@
 
 buildPythonPackage rec {
   pname = "wazeroutecalculator";
-  version = "0.15";
+  version = "0.16";
   format = "setuptools";
 
   src = fetchPypi {
-    pname = "WazeRouteCalculator";
-    inherit version;
-    hash = "sha256-DB5oWthWNwamFG3kNxA/kmUBOVogoSg5LI2KrI39s4M=";
+    inherit pname version;
+    hash = "sha256-tJip0tSlwr7a5UVH77dAPNHag4v1JShU1vHA9xKhbwg=";
   };
 
   propagatedBuildInputs = [ requests ];
