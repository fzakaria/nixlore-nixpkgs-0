From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typeshed-client: 2.11.0 -> 2.13.0
Date: Sat, 06 Jun 2026 20:26:27 +0000
Message-ID: <528933.patch.c211c5773ac0@nixpkgs.nixlore.dev>
In-Reply-To: <528933@nixpkgs.nixlore.dev>
References: <528933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528933/commits/c211c5773ac0bd16c818420977e2c98b48814d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typeshed-client/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typeshed-client/default.nix b/pkgs/development/python-modules/typeshed-client/default.nix
index 3dfe797b072f..b95e6bb681a3 100644
--- a/pkgs/development/python-modules/typeshed-client/default.nix
+++ b/pkgs/development/python-modules/typeshed-client/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  importlib-resources,
   pytestCheckHook,
   setuptools,
   typing-extensions,
@@ -10,20 +9,19 @@
 
 buildPythonPackage rec {
   pname = "typeshed-client";
-  version = "2.11.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JelleZijlstra";
     repo = "typeshed_client";
     tag = "v${version}";
-    hash = "sha256-hSyhGn+xEUjZVrYUYaxZ/3CwNXy4EJ2TG73S9o3o0gw=";
+    hash = "sha256-n7iWe4zh2TqJD0Sv5L5BSHqxOcAmsZ8VLNfSOiPte4A=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    importlib-resources
     typing-extensions
   ];
 
