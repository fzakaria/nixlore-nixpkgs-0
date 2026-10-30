From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioharmony: 1.0.10 -> 1.0.11
Date: Fri, 30 Oct 2026 11:13:49 +0000
Message-ID: <580930.patch.e0b84f5f1421@nixpkgs.nixlore.dev>
In-Reply-To: <580930@nixpkgs.nixlore.dev>
References: <580930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580930/commits/e0b84f5f1421485005d899a5adae94d014d3ea7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Harmony-Libs/aioharmony/releases/tag/v1.0.11
---
 pkgs/development/python-modules/aioharmony/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index 9bf77f30410d..2b95c52b143a 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiohttp,
   async-timeout,
+  blockbuster,
   buildPythonPackage,
   fetchFromGitHub,
   pytest-asyncio,
@@ -13,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioharmony";
-  version = "1.0.10";
+  version = "1.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Harmony-Libs";
     repo = "aioharmony";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j4VlYxGd3I6SLZjJUOSZW9hyfSkX04L/8CGBWp7vTj0=";
+    hash = "sha256-Ry42MfXRII3mSXqpVekTdaUFPmk93rwlOXey8DZMARY=";
   };
 
   build-system = [ setuptools ];
@@ -32,6 +33,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    blockbuster
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
