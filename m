From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/87] python3Packages.busylib: remove disabled
Date: Tue, 01 Dec 2026 15:28:26 +0000
Message-ID: <596149.patch.b857f628eaa6@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/b857f628eaa653aad6805e00b0e77001f7a8d5a3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the dependency on pythonOlder for version 3.10.
---
 pkgs/development/python-modules/busylib/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/busylib/default.nix b/pkgs/development/python-modules/busylib/default.nix
index d6f1bb3c1da9..42a82ab0c9fa 100644
--- a/pkgs/development/python-modules/busylib/default.nix
+++ b/pkgs/development/python-modules/busylib/default.nix
@@ -11,7 +11,6 @@
   pydantic-settings,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   setuptools-scm,
   typing-extensions,
@@ -24,8 +23,6 @@ buildPythonPackage (finalAttrs: {
   version = "2.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "busy-app";
     repo = "busylib-py";
