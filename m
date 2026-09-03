From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.boto3-stubs: 1.43.86 -> 1.43.87
Date: Thu, 03 Sep 2026 16:32:32 +0000
Message-ID: <559579.patch.68b08c96bbac@nixpkgs.nixlore.dev>
In-Reply-To: <559579@nixpkgs.nixlore.dev>
References: <559579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559579/commits/68b08c96bbac2010d89339edc911dadd427add40
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index b428c525172e..7c083a97530c 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.86";
+  version = "1.43.87";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-RBP6g7v0yyEsu7p9nt7oWGXvloFIPh4CniUxszNqm4I=";
+    hash = "sha256-keMOAPVVlVjuiyCYP/qs4j5IEAEIUC1tlkuQ14bf88A=";
   };
 
   build-system = [ setuptools ];
