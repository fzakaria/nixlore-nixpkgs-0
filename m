From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.shiny: 1.5.1 -> 1.7.0
Date: Thu, 27 Aug 2026 00:11:47 +0000
Message-ID: <556863.patch.97bb964f01d6@nixpkgs.nixlore.dev>
In-Reply-To: <556863@nixpkgs.nixlore.dev>
References: <556863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556863/commits/97bb964f01d6e9cea5b6a0008bc33ec5ecff4c4a
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 107e6a17233f..7fbb4164db45 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -16,6 +16,7 @@
   markdown-it-py,
   mdit-py-plugins,
   narwhals,
+  opentelemetry-api,
   orjson,
   packaging,
   platformdirs,
@@ -36,6 +37,7 @@
   langchain-core,
   ollama,
   openai,
+  opentelemetry-sdk,
   pandas,
   polars,
   pytest-asyncio,
@@ -45,17 +47,16 @@
   pytest-xdist,
   pytestCheckHook,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "shiny";
-  version = "1.5.1";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-shiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8iqnm1SQ4h0GuwqKDzL6qEdbw0gJ2a5Aqg5WJgbaKBI=";
+    hash = "sha256-4DnWfJS3vb2AASXyhLBcYhBh4LjLihTEIylm2ChWNtk=";
   };
 
   build-system = [
@@ -71,6 +72,7 @@ buildPythonPackage (finalAttrs: {
     markdown-it-py
     mdit-py-plugins
     narwhals
+    opentelemetry-api
     orjson
     packaging
     platformdirs
@@ -101,6 +103,7 @@ buildPythonPackage (finalAttrs: {
     langchain-core
     ollama
     openai
+    opentelemetry-sdk
     pandas
     polars
     pytest-asyncio
