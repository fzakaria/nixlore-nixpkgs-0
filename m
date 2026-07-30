From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pystalk: bump to version 0.9.0
Date: Thu, 30 Jul 2026 07:43:13 +0000
Message-ID: <547337.patch.d0961d4dc04e@nixpkgs.nixlore.dev>
In-Reply-To: <547337@nixpkgs.nixlore.dev>
References: <547337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547337/commits/d0961d4dc04e03710e409f7df34435a701724e60
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystalk/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystalk/default.nix b/pkgs/development/python-modules/pystalk/default.nix
index a3458bf79ec5..2c1882a5d6e4 100644
--- a/pkgs/development/python-modules/pystalk/default.nix
+++ b/pkgs/development/python-modules/pystalk/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystalk";
-  version = "0.8.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "NUCCllxw4egR4OLUDv+c8D1ie67YnB8RjqZ2bXzepYE=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-cX5P0KAjbyjJU6EcL0gvifNNlCGHTc89jacGWhVgFH0=";
   };
 
   build-system = [ setuptools ];
