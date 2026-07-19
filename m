From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.babelgladeextractor: 0.7.0 -> 0.7.2
Date: Sun, 19 Jul 2026 00:46:01 +0000
Message-ID: <543370.patch.4a04e440c4fd@nixpkgs.nixlore.dev>
In-Reply-To: <543370@nixpkgs.nixlore.dev>
References: <543370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543370/commits/4a04e440c4fdf1dd3037345f850d7565f12c15e9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/babelgladeextractor/default.nix        | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/babelgladeextractor/default.nix b/pkgs/development/python-modules/babelgladeextractor/default.nix
index 81c9f15f3920..b08ab5a525ce 100644
--- a/pkgs/development/python-modules/babelgladeextractor/default.nix
+++ b/pkgs/development/python-modules/babelgladeextractor/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "babelgladeextractor";
-  version = "0.7.0";
+  version = "0.7.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,10 +17,8 @@ buildPythonPackage (finalAttrs: {
   disabled = (!isPy3k); # uses python3 specific file io in setup.py
 
   src = fetchPypi {
-    pname = "BabelGladeExtractor";
-    inherit (finalAttrs) version;
-    extension = "tar.bz2";
-    hash = "sha256-vPgF4otLsYyLaQmmWnz1x8K8v0rlCxZIeMloLSInF5g=";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-8LWmsQMPbgX0UbZld77m2WXn4VR+46lvfKoNlJ/GNv0=";
   };
 
   build-system = [ setuptools ];
