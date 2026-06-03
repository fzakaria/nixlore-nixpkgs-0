From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf: 1.27.2.3 -> internal-rf2.4.1
Date: Wed, 03 Jun 2026 21:09:29 +0000
Message-ID: <527739.patch.f3d299612bf4@nixpkgs.nixlore.dev>
In-Reply-To: <527739@nixpkgs.nixlore.dev>
References: <527739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527739/commits/f3d299612bf4650ae7e8797eb28e0533ab8bafca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymupdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index a087c6442d91..a27f25e3c72e 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pymupdf";
-  version = "1.27.2.3";
+  version = "internal-rf2.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymupdf";
     repo = "PyMuPDF";
     tag = finalAttrs.version;
-    hash = "sha256-KeddkzRkJ/tcINftYrx/BY0Z3WUaTU9iBqL5UorvclU=";
+    hash = "sha256-LD5bT5KgPSV6qQnuKOOjMaaBAux2rJJ20dXMDgaTzjE=";
   };
 
   patches = [
