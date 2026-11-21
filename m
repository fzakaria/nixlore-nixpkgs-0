From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.ase: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:02 +0000
Message-ID: <591501.patch.ed256cb1033c@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/ed256cb1033c90a196902b6890c19ee99936e76a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestWarning: fixture 'fixture_indices' is wrapped by @staticmethod above @pytest.fixture; place @pytest.fixture above @staticmethod
---
 pkgs/development/python-modules/ase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ase/default.nix b/pkgs/development/python-modules/ase/default.nix
index ad2617bfbf34..dafa2e5b1d29 100644
--- a/pkgs/development/python-modules/ase/default.nix
+++ b/pkgs/development/python-modules/ase/default.nix
@@ -20,7 +20,7 @@
 
   # tests
   addBinToPathHook,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-mock,
   pytest-xdist,
   writableTmpDirAsHomeHook,
@@ -55,7 +55,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     addBinToPathHook
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-mock
     pytest-xdist
     writableTmpDirAsHomeHook
