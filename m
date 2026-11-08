From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safehttpx: 0.1.7 -> 0.2.0
Date: Sun, 08 Nov 2026 07:13:20 +0000
Message-ID: <584847.patch.6da1104b3c98@nixpkgs.nixlore.dev>
In-Reply-To: <584847@nixpkgs.nixlore.dev>
References: <584847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584847/commits/6da1104b3c9841cdff11f9bc82a454582be945fd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safehttpx/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/safehttpx/default.nix b/pkgs/development/python-modules/safehttpx/default.nix
index 52b03022a64f..a04807656d73 100644
--- a/pkgs/development/python-modules/safehttpx/default.nix
+++ b/pkgs/development/python-modules/safehttpx/default.nix
@@ -3,17 +3,17 @@
   buildPythonPackage,
   fetchPypi,
   hatchling,
-  httpx,
+  httpx2,
 }:
 
 buildPythonPackage rec {
   pname = "safehttpx";
-  version = "0.1.7";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2yAcCXjEHt24u0gPPu5Z3WcwT92RZGA16dmnIASanSM=";
+    hash = "sha256-vWmKWhcwd3BAzP2sCu96e9sQ9ZkxeWxMmcAD3JDf8oE=";
   };
 
   build-system = [
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    httpx
+    httpx2
   ];
 
   pythonImportsCheck = [ "safehttpx" ];
