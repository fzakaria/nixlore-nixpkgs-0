From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atomman: fix build
Date: Thu, 26 Mar 2026 06:19:25 +0000
Message-ID: <503614.patch.48a0228d0375@nixpkgs.nixlore.dev>
In-Reply-To: <503614@nixpkgs.nixlore.dev>
References: <503614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503614/commits/48a0228d037509f1e5b49db4b7913a4c53c1df6b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atomman/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 412eb22f84c8..ba34af334a7e 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -21,8 +21,8 @@
 
   # tests
   phonopy,
+  spglib,
   pytestCheckHook,
-
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -69,6 +69,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     phonopy
     pytestCheckHook
+    spglib
   ];
 
   disabledTests = [
