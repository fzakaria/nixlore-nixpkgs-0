From: "Andreas" <asamonik@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pwntools: 4.14.1 -> 4.15.0
Date: Wed, 19 Nov 2025 11:49:06 +0000
Message-ID: <463162.patch.2e4b964705ce@nixpkgs.nixlore.dev>
In-Reply-To: <463162@nixpkgs.nixlore.dev>
References: <463162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463162/commits/2e4b964705ce2b47d7e762d4f70fcea39df371fd
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index ce3b58296aa8..461e08b06e19 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -33,12 +33,12 @@ let
 in
 buildPythonPackage rec {
   pname = "pwntools";
-  version = "4.14.1";
+  version = "4.15.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YPBJdtFyISDRi51QVTQIoCRmS1z4iPNvJYr8pL8DXKw=";
+    hash = "sha256-2ZqRcpjBynJBtRu6mtIhLyr0Qe9mSIBZskJlCOmip3Y=";
   };
 
   postPatch = ''
