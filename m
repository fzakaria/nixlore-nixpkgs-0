From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.qtile-extras: 0.33.0 -> 0.34.0
Date: Tue, 16 Dec 2025 19:01:19 +0000
Message-ID: <471435.patch.0a9abf7a92b8@nixpkgs.nixlore.dev>
In-Reply-To: <471435@nixpkgs.nixlore.dev>
References: <471435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471435/commits/0a9abf7a92b83823056733b981224d3a2556a2a6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index edb9d1ce13b6..7c2a35db3531 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  anyio,
   gobject-introspection,
   gtk3,
   imagemagick,
@@ -21,14 +22,14 @@
 }:
 buildPythonPackage rec {
   pname = "qtile-extras";
-  version = "0.33.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elParaguayo";
     repo = "qtile-extras";
     tag = "v${version}";
-    hash = "sha256-3aN2MrD1U5iBneVbYtNeWpK+JAQunGpemDpJnDuQdVI=";
+    hash = "sha256-hDbNp9izcv8oaLkBbyjsY7vWZpC3vbuMlXi14cMOC3M=";
   };
 
   build-system = [ setuptools-scm ];
@@ -36,6 +37,7 @@ buildPythonPackage rec {
   dependencies = [ gtk3 ];
 
   nativeCheckInputs = [
+    anyio
     gobject-introspection
     imagemagick
     keyring
