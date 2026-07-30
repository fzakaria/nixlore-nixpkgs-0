From: "Joseph Crail" <jbcrail@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pystalk: bump to version 0.9.1
Date: Thu, 30 Jul 2026 07:43:14 +0000
Message-ID: <547337.patch.cecdabff092b@nixpkgs.nixlore.dev>
In-Reply-To: <547337@nixpkgs.nixlore.dev>
References: <547337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547337/commits/cecdabff092bf2d78dfe33173dcf80239ac01195
X-GitHub-Login: jbcrail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystalk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystalk/default.nix b/pkgs/development/python-modules/pystalk/default.nix
index 2c1882a5d6e4..f06cfe5ce02a 100644
--- a/pkgs/development/python-modules/pystalk/default.nix
+++ b/pkgs/development/python-modules/pystalk/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystalk";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-cX5P0KAjbyjJU6EcL0gvifNNlCGHTc89jacGWhVgFH0=";
+    hash = "sha256-s6mPn5+DI1b8l746+mEtZDzAHhqM3MaEhZAjJbfW/q8=";
   };
 
   build-system = [ setuptools ];
