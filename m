From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.losant-rest: adjust naming
Date: Mon, 02 Mar 2026 09:17:31 +0000
Message-ID: <495758.patch.48f486bc70a9@nixpkgs.nixlore.dev>
In-Reply-To: <495758@nixpkgs.nixlore.dev>
References: <495758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495758/commits/48f486bc70a930d608d23a656567cf93e3d74f73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/losant-rest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/losant-rest/default.nix b/pkgs/development/python-modules/losant-rest/default.nix
index 4e694b7a0e48..4847a804f0e6 100644
--- a/pkgs/development/python-modules/losant-rest/default.nix
+++ b/pkgs/development/python-modules/losant-rest/default.nix
@@ -29,9 +29,9 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  enabledTestPaths = [ "tests/platformrest_tests.py" ];
+  enabledTestPaths = [ "tests/losant_rest_test.py" ];
 
-  pythonImportsCheck = [ "platformrest" ];
+  pythonImportsCheck = [ "losant_rest" ];
 
   meta = {
     description = "Python module for consuming the Losant IoT Platform API";
