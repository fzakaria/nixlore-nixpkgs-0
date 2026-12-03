From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyoverkiz: 2.3.2 -> 2.3.3
Date: Thu, 03 Dec 2026 01:32:07 +0000
Message-ID: <596880.patch.64deba31a789@nixpkgs.nixlore.dev>
In-Reply-To: <596880@nixpkgs.nixlore.dev>
References: <596880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596880/commits/64deba31a78918c892541324afac21b4ef5abff3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v2.3.2...v2.3.3

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v2.3.3
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 2fbf2d0d998b..aaa2137e0936 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -8,21 +8,21 @@
   cattrs,
   fetchFromGitHub,
   hatchling,
+  pycognito,
   pytest-asyncio,
   pytestCheckHook,
-  warrant-lite,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyoverkiz";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xEp19XOCfMcIU1s26FISC9KCzI5jexAwLzCWJWVOjv0=";
+    hash = "sha256-Kt+YsmOfprwfkD1K3pBwezDYqAWa8IqJWYYFKPml9D8=";
   };
 
   build-system = [ hatchling ];
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     nexity = [
       boto3
-      warrant-lite
+      pycognito
     ];
   };
 
