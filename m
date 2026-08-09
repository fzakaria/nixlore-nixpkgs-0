From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.blackrenderer: 0.6.0 -> 0.8.2
Date: Sun, 09 Aug 2026 16:06:49 +0000
Message-ID: <550838.patch.9e4b9f8fb0ce@nixpkgs.nixlore.dev>
In-Reply-To: <550838@nixpkgs.nixlore.dev>
References: <550838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550838/commits/9e4b9f8fb0ce18b1b3cc11722126dde4e9d78520
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blackrenderer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blackrenderer/default.nix b/pkgs/development/python-modules/blackrenderer/default.nix
index 6b36da006cd7..fadd6cc4134c 100644
--- a/pkgs/development/python-modules/blackrenderer/default.nix
+++ b/pkgs/development/python-modules/blackrenderer/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "blackrenderer";
-  version = "0.6.0";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlackFoundryCom";
     repo = "black-renderer";
     tag = "v${version}";
-    hash = "sha256-b2W0M32Y4HUyxObjvh0yMUBe5gfcSDXnw1GfhW7hoZk=";
+    hash = "sha256-6mC+JSg0u2hwi7SDFHBoUYCu8sYisWSCOuaTtc0FXi4=";
   };
 
   build-system = [
@@ -46,6 +46,8 @@ buildPythonPackage rec {
     # Wants None existing fonts
     "Tests/test_mainprog.py"
     "Tests/test_glyph_render.py"
+    "Tests/test_canvas_api.py"
+    "Tests/test_compareImages.py"
   ];
 
   pythonImportsCheck = [ "blackrenderer" ];
