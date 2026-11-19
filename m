From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.temporalio: 1.36.0 -> 1.36.1
Date: Thu, 19 Nov 2026 21:56:27 +0000
Message-ID: <590624.patch.d646049d3732@nixpkgs.nixlore.dev>
In-Reply-To: <590624@nixpkgs.nixlore.dev>
References: <590624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590624/commits/d646049d3732f52a5bfc0ef777cf0085b3e72376
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/temporalio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 5c4b5b1de64b..5fc45a68f562 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "temporalio";
-  version = "1.36.0";
+  version = "1.36.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     repo = "sdk-python";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-V66eqH5rERC9EdzAMrJEDlzecky/0BMN52O1VBpAiOo=";
+    hash = "sha256-Ri8wvWkfhTJcaYWTb6+1IWOLbsVbW8USaWOXVLN/QGk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-LxKaviW+MKikllJSyz9YZy63ODSvdXI3gBEPgK42bDc=";
+    hash = "sha256-Xe0mIsgHExd+jBiC6Pr9ld7NgZPSs5+eGdUkNfQdL2g=";
   };
 
   cargoRoot = "temporalio/bridge";
