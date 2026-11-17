From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.aiogithubapi: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:18 +0000
Message-ID: <589427.patch.cbeb6e52ece8@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/cbeb6e52ece8d01fad0a51d8a852218045ee6dcd
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AttributeError: 'FixtureManager' object has no attribute '_arg2fixturedefs'
---
 pkgs/development/python-modules/aiogithubapi/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiogithubapi/default.nix b/pkgs/development/python-modules/aiogithubapi/default.nix
index 755a158d9300..e5f19b35e7b4 100644
--- a/pkgs/development/python-modules/aiogithubapi/default.nix
+++ b/pkgs/development/python-modules/aiogithubapi/default.nix
@@ -7,8 +7,7 @@
   fetchFromGitHub,
   hatchling,
   pytest-asyncio,
-  pytestCheckHook,
-  sigstore,
+  pytest9_1CheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -46,7 +45,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
     writableTmpDirAsHomeHook
   ];
 
