From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gql: 4.0.0 -> 4.4.0
Date: Thu, 26 Nov 2026 10:53:04 +0000
Message-ID: <593555.patch.c7262c35daa3@nixpkgs.nixlore.dev>
In-Reply-To: <593555@nixpkgs.nixlore.dev>
References: <593555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593555/commits/c7262c35daa3a51377e973f143656e3250217330
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gql/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gql/default.nix b/pkgs/development/python-modules/gql/default.nix
index 2ece9094ad0f..89e4adf1fecd 100644
--- a/pkgs/development/python-modules/gql/default.nix
+++ b/pkgs/development/python-modules/gql/default.nix
@@ -3,7 +3,7 @@
   aiofiles,
   aiohttp,
   anyio,
-  backoff,
+  tenacity,
   botocore,
   buildPythonPackage,
   fetchFromGitHub,
@@ -23,21 +23,21 @@
 
 buildPythonPackage rec {
   pname = "gql";
-  version = "4.0.0";
+  version = "4.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "gql";
     tag = "v${version}";
-    hash = "sha256-bPdlFN6MRT6G9Mw2g2BBfsOGpQmT7pbRatpqa7CImSs=";
+    hash = "sha256-JsW+bbMWa7lQcebbAczbfKS4uzmI8Q9uU/tvq6aoevE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     anyio
-    backoff
+    tenacity
     graphql-core
     yarl
   ];
