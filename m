From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 93/93] python3Packages.gql: 4.0.0 -> 4.4.0
Date: Thu, 26 Nov 2026 10:38:00 +0000
Message-ID: <593545.patch.7400b264fdf9@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/7400b264fdf93872a18939316080f55d84b63dd3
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
