From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crossandra: fix build
Date: Wed, 22 Jul 2026 19:08:22 +0000
Message-ID: <544645.patch.c109d77771cd@nixpkgs.nixlore.dev>
In-Reply-To: <544645@nixpkgs.nixlore.dev>
References: <544645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544645/commits/c109d77771cd084a1e47a00a370d3f5164d0a39b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crossandra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/crossandra/default.nix b/pkgs/development/python-modules/crossandra/default.nix
index 22f6c60a4126..5337c27a71af 100644
--- a/pkgs/development/python-modules/crossandra/default.nix
+++ b/pkgs/development/python-modules/crossandra/default.nix
@@ -6,6 +6,7 @@
   hatch-mypyc,
   pytestCheckHook,
   result,
+  ast-serialize,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,6 +24,7 @@ buildPythonPackage (finalAttrs: {
   build-system = [
     hatchling
     hatch-mypyc
+    ast-serialize
   ];
 
   dependencies = [ result ];
