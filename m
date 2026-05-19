From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-glanceclient: 4.11.0 -> 4.12.0
Date: Tue, 19 May 2026 12:47:11 +0000
Message-ID: <521925.patch.34bbccf37d06@nixpkgs.nixlore.dev>
In-Reply-To: <521925@nixpkgs.nixlore.dev>
References: <521925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521925/commits/34bbccf37d06683ce13ee77b9c21f8391a9b8c5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-glanceclient/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-glanceclient/default.nix b/pkgs/development/python-modules/python-glanceclient/default.nix
index a6035fd9b3ee..b4cd16b673c0 100644
--- a/pkgs/development/python-modules/python-glanceclient/default.nix
+++ b/pkgs/development/python-modules/python-glanceclient/default.nix
@@ -22,7 +22,7 @@
 }:
 let
   pname = "python-glanceclient";
-  version = "4.11.0";
+  version = "4.12.0";
 
   disabledTests = [
     # Skip tests which require networking.
@@ -52,7 +52,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "python_glanceclient";
     inherit version;
-    hash = "sha256-XOIRi/50YpNIBZFmF+U3vFsA/UyrP7e7iKT5JTlwVi0=";
+    hash = "sha256-OQVWVzyHNkCa2qPIuoAODZ/BsS4vttaTm43+mZRo9Q8=";
   };
 
   postPatch = ''
