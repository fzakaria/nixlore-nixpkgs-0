From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.pyee: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:21 +0000
Message-ID: <589427.patch.e2d9d91e18a0@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/e2d9d91e18a030eda3c208082101e883ef8786b9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'. Did you mean: '_arg2node2fixturedefs'?
---
 pkgs/development/python-modules/pyee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyee/default.nix b/pkgs/development/python-modules/pyee/default.nix
index 532c0c9659da..d55349fde8c8 100644
--- a/pkgs/development/python-modules/pyee/default.nix
+++ b/pkgs/development/python-modules/pyee/default.nix
@@ -5,7 +5,7 @@
   mock,
   pytest-asyncio_0,
   pytest-trio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   setuptools,
   setuptools-scm,
   twisted,
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     mock
     pytest-asyncio_0
     pytest-trio
-    pytestCheckHook
+    pytest9_1CheckHook
     twisted
   ];
 
