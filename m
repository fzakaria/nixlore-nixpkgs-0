From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-swagger-ui: 5.34.1 -> 5.36.0
Date: Wed, 25 Nov 2026 17:16:48 +0000
Message-ID: <593169.patch.dd8fd52a350c@nixpkgs.nixlore.dev>
In-Reply-To: <593169@nixpkgs.nixlore.dev>
References: <593169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593169/commits/dd8fd52a350c689f98da035550d931a3bbacb871
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-swagger-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index 4afd54f42592..b4aab913b58a 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flask-swagger-ui";
-  version = "5.34.1";
+  version = "5.36.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_swagger_ui";
     inherit (finalAttrs) version;
-    hash = "sha256-45wQLT9htNVGe3PGpNLkCE+ALaYt4HPD5WwPIutqU6o=";
+    hash = "sha256-4nsXhSq1i+r63ZE4fbfuB03a0UrAPmXXTFmQcFeDtSo=";
   };
 
   build-system = [ setuptools ];
