From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapproxy: 6.1.1 -> 7.0.0
Date: Mon, 10 Aug 2026 17:37:32 +0000
Message-ID: <551209.patch.22a7b4f88fe2@nixpkgs.nixlore.dev>
In-Reply-To: <551209@nixpkgs.nixlore.dev>
References: <551209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551209/commits/22a7b4f88fe21a0dd2c82905b2f6e690ab56e3a3
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index 84d035bf607c..d362948b8e77 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mapproxy";
-  version = "6.1.1";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mapproxy";
     repo = "mapproxy";
     tag = finalAttrs.version;
-    hash = "sha256-uEnmYL6dzjR5p6MVXW23IJY1tJqfMhCjbHBDnlvaYrE=";
+    hash = "sha256-R2lL0lEXnu3tAg9fsI7zTY7DSMcxmu9ohUTkG5XL6l0=";
   };
 
   prePatch = ''
@@ -30,6 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     boto3 # needed for caches service
     jinja2
     jsonschema
+    multiprocess
     pillow
     python-dateutil
     pyyaml
