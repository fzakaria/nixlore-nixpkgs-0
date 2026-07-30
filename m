From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] python3Packages.httpcore2: 2.2.0 -> 2.3.0
Date: Thu, 30 Jul 2026 21:37:24 +0000
Message-ID: <547558.patch.e4f17ff3c910@nixpkgs.nixlore.dev>
In-Reply-To: <547558@nixpkgs.nixlore.dev>
References: <547558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547558/commits/e4f17ff3c91065c797de6c3a7701fc5a8ff8f320
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/httpx2/blob/v2.3.0/src/httpcore2/CHANGELOG.md
(cherry picked from commit b08640f0504445033ca3008b2a5c1bf9b3e8ead1)
---
 pkgs/development/python-modules/httpcore2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/httpcore2/default.nix b/pkgs/development/python-modules/httpcore2/default.nix
index f7708b751017..cfbbf8113342 100644
--- a/pkgs/development/python-modules/httpcore2/default.nix
+++ b/pkgs/development/python-modules/httpcore2/default.nix
@@ -9,8 +9,8 @@
   uv-dynamic-versioning,
 
   # dependencies
-  certifi,
   h11,
+  truststore,
 
   # optional dependencies
   h2,
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpcore2";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "httpx2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RdoMDF5XVOkb4JCmytdF0JmBfTUcHuM1N+SD8r+RNiU=";
+    hash = "sha256-cW6meHx6VBMz5r/lXCKKK7Sq4e2nk+n1A5YTNtR2kB4=";
   };
 
   postPatch = ''
@@ -50,8 +50,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    certifi
     h11
+    truststore
   ];
 
   optional-dependencies = {
