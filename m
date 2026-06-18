From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] python3Packages.boto3-stubs: 1.43.31 -> 1.43.32
Date: Thu, 18 Jun 2026 07:46:13 +0000
Message-ID: <532912.patch.84c975b7c90e@nixpkgs.nixlore.dev>
In-Reply-To: <532912@nixpkgs.nixlore.dev>
References: <532912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532912/commits/84c975b7c90e2a6822b30b6cf692139919f1808e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 7537965bf7e9..544c2af1ebe0 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.31";
+  version = "1.43.32";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-/b2tYnqU0wMzJ2TK1K4ms12MSWOvJuuqODUOWA2VTxU=";
+    hash = "sha256-1jpnmxnBJCJpiLHbomnLWCgBdax0NWcyEsEJBPz/rug=";
   };
 
   build-system = [ setuptools ];
