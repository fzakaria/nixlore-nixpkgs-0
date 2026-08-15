From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.itkwasm-downsample-emscripten: 2.0.0 -> 2.0.2
Date: Sat, 15 Aug 2026 10:12:46 +0000
Message-ID: <552937.patch.f7ade4bcfd79@nixpkgs.nixlore.dev>
In-Reply-To: <552937@nixpkgs.nixlore.dev>
References: <552937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552937/commits/f7ade4bcfd79330314ff8889378b29cc4674c82e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/itkwasm-downsample-emscripten/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix b/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
index 3531b3a5affb..bf4522d9f8e7 100644
--- a/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
+++ b/pkgs/development/python-modules/itkwasm-downsample-emscripten/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "itkwasm-downsample-emscripten";
-  version = "2.0.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "itkwasm_downsample_emscripten";
     inherit (finalAttrs) version;
-    hash = "sha256-Gz4sO6udvY/5AZzQcB5DE6+pk2cmSMmuQor7wNj9Wv8=";
+    hash = "sha256-XXyuPiaiP6UIkOXlC/WzjfRIobfzBW7SQgLbBFV+zuQ=";
   };
 
   build-system = [
