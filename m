From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.aiohasupervisor: pin to pytest 9.1.
Date: Tue, 17 Nov 2026 09:43:20 +0000
Message-ID: <589427.patch.b27f3ee9abb4@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/b27f3ee9abb452443219156d1ba88f5c4ad8f2fc
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/aiohasupervisor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
index 8ef98119b056..5912a2f38a13 100644
--- a/pkgs/development/python-modules/aiohasupervisor/default.nix
+++ b/pkgs/development/python-modules/aiohasupervisor/default.nix
@@ -10,7 +10,7 @@
   pytest-aiohttp,
   pytest-cov-stub,
   pytest-timeout,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   setuptools,
   yarl,
 }:
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-cov-stub
     pytest-timeout
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "aiohasupervisor" ];
