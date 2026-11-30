From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.temporalio: 1.36.1 -> 1.37.0
Date: Mon, 30 Nov 2026 18:38:47 +0000
Message-ID: <595704.patch.74d39ecdfeb3@nixpkgs.nixlore.dev>
In-Reply-To: <595704@nixpkgs.nixlore.dev>
References: <595704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595704/commits/74d39ecdfeb3afeb1bb7f9aa218ede6e2fda6694
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/temporalio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 5fc45a68f562..79d9c894a179 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "temporalio";
-  version = "1.36.1";
+  version = "1.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     repo = "sdk-python";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-Ri8wvWkfhTJcaYWTb6+1IWOLbsVbW8USaWOXVLN/QGk=";
+    hash = "sha256-Mtf5n5wkurdU4fRg+Uy5pyMXI7Q3ifYopxiDWM6kMIM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-Xe0mIsgHExd+jBiC6Pr9ld7NgZPSs5+eGdUkNfQdL2g=";
+    hash = "sha256-kOiRfSGYy+TGDM/sdS8XnF0x9C/YOQgz7HX5PKkRwns=";
   };
 
   cargoRoot = "temporalio/bridge";
