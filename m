From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.certomancer: 0.14.0 -> 0.16.0
Date: Mon, 16 Nov 2026 17:45:01 +0000
Message-ID: <589107.patch.69a514b01223@nixpkgs.nixlore.dev>
In-Reply-To: <589107@nixpkgs.nixlore.dev>
References: <589107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589107/commits/69a514b01223555d0903df150e2962066fceda36
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certomancer/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/certomancer/default.nix b/pkgs/development/python-modules/certomancer/default.nix
index 1a0d61e8f6c2..a365d0917509 100644
--- a/pkgs/development/python-modules/certomancer/default.nix
+++ b/pkgs/development/python-modules/certomancer/default.nix
@@ -13,7 +13,6 @@
   cryptography,
   python-dateutil,
   pyyaml,
-  tzlocal,
 
   # optional-dependencies
   requests-mock,
@@ -32,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "certomancer";
-  version = "0.14.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "certomancer";
     tag = "v${version}";
-    hash = "sha256-rsugn1g8iYESrC+IUSbxCAbwnKXWG+ubbUj9QdZB+Ow=";
+    hash = "sha256-vWOpxPxVBkikpyiKRi0qQCNJLC1iIZD/gzvCUhpyeMU=";
   };
 
   build-system = [
@@ -53,7 +52,6 @@ buildPythonPackage rec {
     cryptography
     python-dateutil
     pyyaml
-    tzlocal
   ];
 
   optional-dependencies = {
