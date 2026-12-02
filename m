From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sqlparse: 0.5.5 -> 0.6.0
Date: Wed, 02 Dec 2026 14:49:46 +0000
Message-ID: <596653.patch.4b303306c949@nixpkgs.nixlore.dev>
In-Reply-To: <596653@nixpkgs.nixlore.dev>
References: <596653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596653/commits/4b303306c9499ac7359f23e0771f7c1b0beabeb3
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/andialbrecht/sqlparse/blob/0.6.0/CHANGELOG

This commit was automatically generated using update-python-libraries.

(cherry picked from commit c8aaca7605d30117fd91a4d972348d9742fb23a7)
---
 pkgs/development/python-modules/sqlparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlparse/default.nix b/pkgs/development/python-modules/sqlparse/default.nix
index 20086d0bb43e..c6e5573c5b26 100644
--- a/pkgs/development/python-modules/sqlparse/default.nix
+++ b/pkgs/development/python-modules/sqlparse/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "sqlparse";
-  version = "0.5.5";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4g1KmwuFhf32OxDTAGbHyUxden7EfIiaLYOjyqk/8o4=";
+    hash = "sha256-ETw1x1Nlq5zJxyMdaMZCj7EcCF/I6esa1lm33b9s0rk=";
   };
 
   build-system = [ hatchling ];
