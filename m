From: "Grische" <github@grische.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unstructured: 0.18.28 -> 0.18.31
Date: Fri, 05 Jun 2026 15:55:17 +0000
Message-ID: <528482.patch.0d431aa197b0@nixpkgs.nixlore.dev>
In-Reply-To: <528482@nixpkgs.nixlore.dev>
References: <528482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528482/commits/0d431aa197b031f57c578117f8390bf3fa27447d
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6
---
 pkgs/development/python-modules/unstructured/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index e46a48df4554..058da8228165 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -117,7 +117,7 @@
   grpcio,
 }:
 let
-  version = "0.18.28";
+  version = "0.18.31";
 in
 buildPythonPackage rec {
   pname = "unstructured";
@@ -128,7 +128,7 @@ buildPythonPackage rec {
     owner = "Unstructured-IO";
     repo = "unstructured";
     tag = version;
-    hash = "sha256-zs7T52SkC9PDnx0O/XChHMfnRnPwbbOz8/8ea3jyjNA=";
+    hash = "sha256-2RGwuCVnoKkqYFVzW7nWuaB9B4IguKSfLO7u1qqAALk=";
   };
 
   build-system = [ setuptools ];
