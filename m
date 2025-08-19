From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypiserver: 2.3.2 -> 2.4.0
Date: Tue, 19 Aug 2025 12:42:25 +0000
Message-ID: <434976.patch.dde7d444566c@nixpkgs.nixlore.dev>
In-Reply-To: <434976@nixpkgs.nixlore.dev>
References: <434976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434976/commits/dde7d444566c9e14c154e8cf69585690df71475f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypiserver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index d6bda6918515..7fe2b94768fe 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "pypiserver";
-  version = "2.3.2";
+  version = "2.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "pypiserver";
     repo = "pypiserver";
     tag = "v${version}";
-    hash = "sha256-ODwDYAEAqel31+kR/BE1yBfgOZOtPz3iaCLg/d6jbb4=";
+    hash = "sha256-tbBSZdkZJGcas3PZ3dj7CqAYNH2Mt0a4aXl6t7E+wNY=";
   };
 
   build-system = [
@@ -86,7 +86,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Minimal PyPI server for use with pip/easy_install";
     homepage = "https://github.com/pypiserver/pypiserver";
-    changelog = "https://github.com/pypiserver/pypiserver/releases/tag/v${version}";
+    changelog = "https://github.com/pypiserver/pypiserver/releases/tag/${src.tag}";
     license = with licenses; [
       mit
       zlib
