From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysignalr: 1.3.0 -> 1.3.2
Date: Fri, 01 May 2026 15:51:29 +0000
Message-ID: <515516.patch.82105cc60a86@nixpkgs.nixlore.dev>
In-Reply-To: <515516@nixpkgs.nixlore.dev>
References: <515516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515516/commits/82105cc60a86e3e43d6a2bb39d857fb86cee667a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/baking-bad/pysignalr/compare/1.3.0...1.3.2

Changelog: https://github.com/baking-bad/pysignalr/blob/1.3.2/CHANGELOG.md
---
 pkgs/development/python-modules/pysignalr/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysignalr/default.nix b/pkgs/development/python-modules/pysignalr/default.nix
index ec93d51da902..b9e28e11d7e9 100644
--- a/pkgs/development/python-modules/pysignalr/default.nix
+++ b/pkgs/development/python-modules/pysignalr/default.nix
@@ -3,10 +3,10 @@
   buildPythonPackage,
   docker,
   fetchFromGitHub,
+  hatchling,
   lib,
   msgpack,
   orjson,
-  poetry-core,
   pytest-asyncio,
   pytestCheckHook,
   requests,
@@ -15,17 +15,17 @@
 
 buildPythonPackage rec {
   pname = "pysignalr";
-  version = "1.3.0";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "baking-bad";
     repo = "pysignalr";
     tag = version;
-    hash = "sha256-3VZuS5q4b85Kuk2B00AeVpLGO232GN8tlfu6UaGmzjE=";
+    hash = "sha256-/Wa2ZeIuvF/4hM79N0rL0DxrBV60BM8/4uvV6ma79Xk=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
