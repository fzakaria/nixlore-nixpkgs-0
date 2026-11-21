From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.grpclib: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:20 +0000
Message-ID: <591501.patch.ed7dc42265b7@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/ed7dc42265b7fa6f949e788e89d8dc81aefdc54d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/grpclib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index 58802844660c..1a538852f4b0 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -9,7 +9,7 @@
   h2,
   multidict,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   setuptools,
 }:
 
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
+    pytest9_1CheckHook
     pytest-asyncio
     async-timeout
     faker
