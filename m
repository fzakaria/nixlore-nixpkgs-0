From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.protobuf-py-ext: 0.3.0 -> 0.7.0
Date: Sat, 24 Oct 2026 12:49:39 +0000
Message-ID: <578312.patch.e25479dc59b7@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312/commits/e25479dc59b7b7e16ef2376bfbe0dd60b5814622
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf-py-ext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py-ext/default.nix b/pkgs/development/python-modules/protobuf-py-ext/default.nix
index 2c50cda6b792..d6e40bee4576 100644
--- a/pkgs/development/python-modules/protobuf-py-ext/default.nix
+++ b/pkgs/development/python-modules/protobuf-py-ext/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf-py-ext";
-  version = "0.3.0";
+  version = "0.7.0";
   pyproject = true;
 
   # No tag on GitHub for this release: bufbuild/protobuf-py's only tag is v0.2.0.
@@ -17,12 +17,12 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "protobuf_py_ext";
     inherit (finalAttrs) version;
-    hash = "sha256-1qNFh+zrXvZ3f7Pe3Bxh8Rktpx1feQSagCitBjE9LYQ=";
+    hash = "sha256-yhnA9dg1cqF3UjoH9FbiqIsf1JwhfjoY+yI/dM18TWo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-sUW+sCV9abJe7NmTEAT0QUKA4QyN0gwrfN1UR47peHU=";
+    hash = "sha256-yLSkE8nbKHJ8rb1sjKgk5kbgZjX/mIzRXkIWhu8DPw8=";
   };
 
   nativeBuildInputs = [
