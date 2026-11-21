From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.qh3: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:41 +0000
Message-ID: <591501.patch.3fbbc29f99a4@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/3fbbc29f99a4bee6f221d2a7d0127284214301bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/qh3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
index ae94d4929dec..e6c66a778fd4 100644
--- a/pkgs/development/python-modules/qh3/default.nix
+++ b/pkgs/development/python-modules/qh3/default.nix
@@ -9,7 +9,7 @@
   pkg-config,
   pytest-asyncio,
   pytest-mock,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   rustPlatform,
   stdenv,
 }:
@@ -58,7 +58,7 @@ buildPythonPackage (finalAttrs: {
     dnspython
     pytest-asyncio
     pytest-mock
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   __darwinAllowLocalNetworking = true;
