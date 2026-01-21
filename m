From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.wazeroutecalculator: 0.15 -> 0.16
Date: Wed, 21 Jan 2026 17:43:31 +0000
Message-ID: <482364.patch.d52e407bae6d@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/d52e407bae6d219eb349c618dc3471b91a1fd15b
X-GitHub-Login: mweinelt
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
