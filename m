From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosmtplib: 5.1.2 -> 5.1.3
Date: Sun, 13 Sep 2026 22:29:36 +0000
Message-ID: <563023.patch.f9af9a917a0c@nixpkgs.nixlore.dev>
In-Reply-To: <563023@nixpkgs.nixlore.dev>
References: <563023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563023/commits/f9af9a917a0cf709c4c46a336ae5f515096435be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cole/aiosmtplib/compare/v5.1.2...v5.1.3

Changelog: https://github.com/cole/aiosmtplib/releases/tag/v5.1.3
---
 pkgs/development/python-modules/aiosmtplib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index 7835d8a23d3e..ee00d3d53dad 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -5,21 +5,21 @@
   fetchFromGitHub,
   hypothesis,
   hatchling,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytestCheckHook,
   trustme,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosmtplib";
-  version = "5.1.2";
+  version = "5.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cole";
     repo = "aiosmtplib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IAWMs4LBfVDMLxgPBnXrHQQ/8yhBYjvd4Fi4k0F19o0=";
+    hash = "sha256-izU4m+XgXYvS9vxlf5I5RWwuQGIoLlef7/Es5N5u7WI=";
   };
 
   build-system = [ hatchling ];
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aiosmtpd
     hypothesis
-    pytest-asyncio_0
+    pytest-asyncio
     pytestCheckHook
     trustme
   ];
