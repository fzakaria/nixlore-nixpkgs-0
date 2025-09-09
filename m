From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.neurokit2: add pywavelets
Date: Tue, 09 Sep 2025 08:10:38 +0000
Message-ID: <441406.patch.c74e3ffcf6a2@nixpkgs.nixlore.dev>
In-Reply-To: <441406@nixpkgs.nixlore.dev>
References: <441406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441406/commits/c74e3ffcf6a25c4ecccca7f5c1255a46acd3946e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neurokit2/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
index 9e2f9acbee32..6a7e2c71fb6f 100644
--- a/pkgs/development/python-modules/neurokit2/default.nix
+++ b/pkgs/development/python-modules/neurokit2/default.nix
@@ -11,6 +11,7 @@
   matplotlib,
   numpy,
   pandas,
+  pywavelets,
   requests,
   scikit-learn,
   scipy,
@@ -22,6 +23,7 @@
   plotly,
   pytest-cov-stub,
   pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +51,7 @@ buildPythonPackage rec {
     matplotlib
     numpy
     pandas
+    pywavelets
     requests
     scikit-learn
     scipy
@@ -61,6 +64,7 @@ buildPythonPackage rec {
     astropy
     coverage
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
