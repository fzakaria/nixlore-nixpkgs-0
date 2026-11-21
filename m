From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.limits: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:10 +0000
Message-ID: <591501.patch.db17e764ee32@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/db17e764ee32e5175ee4975f2d724858be1a31d7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/limits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index b096ab7ca3fe..284789925904 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -17,7 +17,7 @@
   pytest-benchmark,
   pytest-cov-stub,
   pytest-lazy-fixtures,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   redis,
   typing-extensions,
   valkey,
@@ -76,11 +76,11 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     flaky
     hiro
+    pytest9_1CheckHook
     pytest-asyncio
     pytest-benchmark
     pytest-cov-stub
     pytest-lazy-fixtures
-    pytestCheckHook
   ]
   ++ lib.concatAttrValues optional-dependencies;
 
