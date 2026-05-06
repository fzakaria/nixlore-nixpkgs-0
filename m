From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/73] python3Packages.uiprotect: 10.2.6 -> 10.4.1
Date: Wed, 06 May 2026 16:42:05 +0000
Message-ID: <517365.patch.7e7c7fe24093@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/7e7c7fe24093cb814cbe2f4ac93428e23cf9043d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/v10.2.6...v10.4.1

Changelog: https://github.com/uilibs/uiprotect/blob/v10.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index c89e92739902..76410087c29f 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -38,21 +38,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uiprotect";
-  version = "10.2.6";
+  version = "10.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6QU+K5TGmZ0Me2QWVyECGhHYZ0d1t4h+kZfTsKlHV5s=";
+    hash = "sha256-J9SVsExFQMxUQSONsB6G8rb0nIu3sNKtHmiMdy6jpqk=";
   };
 
   build-system = [ poetry-core ];
 
-  pythonRemoveDeps = [
-    "aioshutil"
-    "async-timeout"
+  pythonRelaxDeps = [
+    "platformdirs"
+    "pydantic"
   ];
 
   dependencies = [
