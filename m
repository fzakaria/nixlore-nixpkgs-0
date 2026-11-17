From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.pyu2f: pin to to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:28 +0000
Message-ID: <589427.patch.eee4a3b75781@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/eee4a3b757819a88f5ecef617e919029ec596872
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise all tests fail with exit code 3. If that is a pytest error it
would mean "Internal error".
---
 pkgs/development/python-modules/pyu2f/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyu2f/default.nix b/pkgs/development/python-modules/pyu2f/default.nix
index ac6c0c2c0d19..405c5135e01d 100644
--- a/pkgs/development/python-modules/pyu2f/default.nix
+++ b/pkgs/development/python-modules/pyu2f/default.nix
@@ -6,7 +6,7 @@
   mock,
   pyfakefs,
   pytest-forked,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     mock
     pyfakefs
     pytest-forked
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [
