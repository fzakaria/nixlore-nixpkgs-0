From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.snappy: 3.2 -> 3.3.2
Date: Mon, 05 Jan 2026 23:19:19 +0000
Message-ID: <477313.patch.b24794f9dc3d@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/b24794f9dc3d62d5d4a74a7da3b4a6d1319d1cce
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snappy/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
index 4a83665023db..886f52f385b0 100644
--- a/pkgs/development/python-modules/snappy/default.nix
+++ b/pkgs/development/python-modules/snappy/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage rec {
   pname = "snappy";
-  version = "3.2";
+  version = "3.3.2";
   pyproject = true;
 
   outputs = [
@@ -53,7 +53,7 @@ buildPythonPackage rec {
     owner = "3-manifolds";
     repo = "SnapPy";
     tag = "${version}_as_released";
-    hash = "sha256-IwPxuyVDsL5yML+J06HTKlz52sYrPkohLJ0XDXDwTlo=";
+    hash = "sha256-Pl4Nl0LXNvdtQ/EFVQy0QdUA/Fqoz2QAFWW5nz0bv78=";
   };
 
   patches = [
@@ -62,11 +62,6 @@ buildPythonPackage rec {
       url = "https://github.com/3-manifolds/SnapPy/commit/c6aeeaaec7010a54e4ebdf2e8dad7b384c2ce8e5.patch";
       hash = "sha256-OV3Qr5wO5UHNzVFTPTujIpp5ptel6gvAlcMgrJ8C0KY=";
     })
-    (fetchpatch {
-      name = "fix-test-aarch64.patch";
-      url = "https://github.com/3-manifolds/SnapPy/commit/a8d57db39bc8f486746dc61027779168d0bc316a.patch";
-      hash = "sha256-RsuwaR+7UrVTKlPwQeHblTAN++La7b9BSMdFcJSiX5Q=";
-    })
   ];
 
   postPatch =
