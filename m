From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.rfc8785: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:09:07 +0000
Message-ID: <591501.patch.bc7eb57995b6@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/bc7eb57995b676b98ea2622ad8eacb2741b74eb4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rfc8785/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rfc8785/default.nix b/pkgs/development/python-modules/rfc8785/default.nix
index f911eb13dd5b..e3ddb5a13996 100644
--- a/pkgs/development/python-modules/rfc8785/default.nix
+++ b/pkgs/development/python-modules/rfc8785/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   pytestCheckHook,
 }:
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    flit-core
+    flit-core_3
   ];
 
   nativeCheckInputs = [
