From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] python3Packages.bring-api: use syrupy_5
Date: Fri, 16 Oct 2026 21:02:21 +0000
Message-ID: <574983.patch.1d4d6c87e5ba@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/1d4d6c87e5baa2add7324ce35aabceb324048081
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bring-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bring-api/default.nix b/pkgs/development/python-modules/bring-api/default.nix
index 25de8154f0ca..45199e954cef 100644
--- a/pkgs/development/python-modules/bring-api/default.nix
+++ b/pkgs/development/python-modules/bring-api/default.nix
@@ -10,7 +10,7 @@
   pytestCheckHook,
   python-dotenv,
   setuptools,
-  syrupy,
+  syrupy_5,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio
     pytestCheckHook
     python-dotenv
-    syrupy
+    syrupy_5
   ];
 
   pythonImportsCheck = [ "bring_api" ];
