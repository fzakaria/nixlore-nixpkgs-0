From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.itkwasm-downsample-emscripten: 1.8.1 -> 2.0.0
Date: Fri, 07 Aug 2026 08:36:44 +0000
Message-ID: <550116.patch.db3f7902a6fd@nixpkgs.nixlore.dev>
In-Reply-To: <550116@nixpkgs.nixlore.dev>
References: <550116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550116/commits/db3f7902a6fd98a88cbbb05c98fb508656cc2758
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/itkwasm-downsample-emscripten/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix b/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
index 87fa26c38d1c..3531b3a5affb 100644
--- a/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
+++ b/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "itkwasm-downsample-emscripten";
-  version = "1.8.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "itkwasm_downsample_emscripten";
     inherit (finalAttrs) version;
-    hash = "sha256-kF851K6cy1jozPxd5zE8XVnBAHMljmOqtvpmfmQDZy4=";
+    hash = "sha256-Gz4sO6udvY/5AZzQcB5DE6+pk2cmSMmuQor7wNj9Wv8=";
   };
 
   build-system = [
