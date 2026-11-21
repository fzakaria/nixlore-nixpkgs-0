From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.lsprotocol: pin to flit-core 3.x
Date: Sat, 21 Nov 2026 22:08:00 +0000
Message-ID: <591501.patch.569ace7171ab@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/569ace7171ab7c3fa28238f2a33ade4fdbe50883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lsprotocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
index f127dc8f7b33..67d7bba0f074 100644
--- a/pkgs/development/python-modules/lsprotocol/default.nix
+++ b/pkgs/development/python-modules/lsprotocol/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   cattrs,
   fetchFromGitHub,
-  flit-core,
+  flit-core_3,
   importlib-resources,
   jsonschema,
   pyhamcrest,
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/packages/python";
 
   build-system = [
-    flit-core
+    flit-core_3
   ];
 
   dependencies = [
