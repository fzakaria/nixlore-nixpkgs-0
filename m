From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.protobuf-py-ext: 0.3.0 -> 0.7.0
Date: Wed, 19 Aug 2026 00:37:02 +0000
Message-ID: <554131.patch.acd288c07042@nixpkgs.nixlore.dev>
In-Reply-To: <554131@nixpkgs.nixlore.dev>
References: <554131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554131/commits/acd288c070428ba2b6f2427f5436befee2299485
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf-py-ext/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/protobuf-py-ext/default.nix b/pkgs/development/python-modules/protobuf-py-ext/default.nix
index 47a9d8f5065f..31b66c07414f 100644
--- a/pkgs/development/python-modules/protobuf-py-ext/default.nix
+++ b/pkgs/development/python-modules/protobuf-py-ext/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "protobuf-py-ext";
-  version = "0.3.0";
+  version = "0.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,12 +18,12 @@ buildPythonPackage (finalAttrs: {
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
