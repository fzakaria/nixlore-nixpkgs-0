From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python313Packages.emojis: use pandoc package instead of module
Date: Sat, 16 Aug 2025 11:10:06 +0000
Message-ID: <434200.patch.916f42d5c5df@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/916f42d5c5dfef66b55f4583e584d8696dae5c26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index 49e9307b9bff..a2765a98f9a1 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -4,7 +4,7 @@
   setuptools,
   pythonOlder,
   unittestCheckHook,
-  pandoc,
+  pkgs,
   lib,
 }:
 let
@@ -27,7 +27,7 @@ buildPythonPackage {
   };
 
   nativeBuildInputs = [
-    pandoc
+    pkgs.pandoc
   ];
 
   preBuild = ''
