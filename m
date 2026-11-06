From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.bellows: 1.1.0 -> 1.2.1
Date: Fri, 06 Nov 2026 01:23:36 +0000
Message-ID: <583840.patch.02e2b86a4d32@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/02e2b86a4d325e65650b2f2d723c77ac2fd4bd59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/bellows/compare/1.1.0...1.2.1

Changelog: https://github.com/zigpy/bellows/releases/tag/1.2.1
---
 pkgs/development/python-modules/bellows/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bellows/default.nix b/pkgs/development/python-modules/bellows/default.nix
index 6a6bb4f6925e..23a4ec042795 100644
--- a/pkgs/development/python-modules/bellows/default.nix
+++ b/pkgs/development/python-modules/bellows/default.nix
@@ -7,6 +7,7 @@
   pytest-asyncio,
   pytest-timeout,
   pytestCheckHook,
+  serialx,
   setuptools,
   voluptuous,
   zigpy,
@@ -14,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bellows";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "bellows";
     tag = finalAttrs.version;
-    hash = "sha256-Qozk8DraiFcKYtI5bh0/6wa+sbAF3dgnGmP1pIE+9H0=";
+    hash = "sha256-5Ysj5mHoUdlSapYwW07qqsLH7svYCtUb9tNzHzi/KB8=";
   };
 
   postPatch = ''
@@ -35,6 +36,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     click
     click-log
+    serialx
     voluptuous
     zigpy
   ];
