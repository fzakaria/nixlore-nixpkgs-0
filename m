From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.python-backoff: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:08:11 +0000
Message-ID: <591501.patch.43c92026ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/43c92026ab9af7bb51afce412d6be8a15cbd4841
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pytest.PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
---
 pkgs/development/python-modules/python-backoff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-backoff/default.nix b/pkgs/development/python-modules/python-backoff/default.nix
index 1f885be78edc..9ec837b20e31 100644
--- a/pkgs/development/python-modules/python-backoff/default.nix
+++ b/pkgs/development/python-modules/python-backoff/default.nix
@@ -5,7 +5,7 @@
   hatchling,
   lib,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   requests,
   responses,
 }:
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     dirty-equals
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
     requests
     responses
   ];
