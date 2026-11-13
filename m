From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-swagger-ui: 5.34.0 -> 5.34.1
Date: Fri, 13 Nov 2026 11:27:35 +0000
Message-ID: <587619.patch.b19bad5d032b@nixpkgs.nixlore.dev>
In-Reply-To: <587619@nixpkgs.nixlore.dev>
References: <587619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587619/commits/b19bad5d032bd7392abd86fe161f1dac83579ec4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-swagger-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index 85e3ada14d6a..4afd54f42592 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flask-swagger-ui";
-  version = "5.34.0";
+  version = "5.34.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_swagger_ui";
     inherit (finalAttrs) version;
-    hash = "sha256-btIGcdgDdpj0bgzwJ3Tv7jZsE3vqtSS2RtMagWOAaOs=";
+    hash = "sha256-45wQLT9htNVGe3PGpNLkCE+ALaYt4HPD5WwPIutqU6o=";
   };
 
   build-system = [ setuptools ];
