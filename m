From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-swagger-ui: 5.32.14 -> 5.34.0
Date: Mon, 02 Nov 2026 04:57:07 +0000
Message-ID: <582092.patch.327046aa187f@nixpkgs.nixlore.dev>
In-Reply-To: <582092@nixpkgs.nixlore.dev>
References: <582092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582092/commits/327046aa187f335ff2d3476805346c6d4ed015c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-swagger-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-swagger-ui/default.nix b/pkgs/development/python-modules/flask-swagger-ui/default.nix
index 249b3145a239..85e3ada14d6a 100644
--- a/pkgs/development/python-modules/flask-swagger-ui/default.nix
+++ b/pkgs/development/python-modules/flask-swagger-ui/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flask-swagger-ui";
-  version = "5.32.14";
+  version = "5.34.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "flask_swagger_ui";
     inherit (finalAttrs) version;
-    hash = "sha256-p3lUxjMu7Q+SaCt71+90n2MSf3NlqEqaimh+JvzEOg4=";
+    hash = "sha256-btIGcdgDdpj0bgzwJ3Tv7jZsE3vqtSS2RtMagWOAaOs=";
   };
 
   build-system = [ setuptools ];
