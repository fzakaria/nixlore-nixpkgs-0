From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ha-mcp: 9.0.0 -> 9.1.0
Date: Fri, 06 Nov 2026 01:03:49 +0000
Message-ID: <583835.patch.15127f298b32@nixpkgs.nixlore.dev>
In-Reply-To: <583835@nixpkgs.nixlore.dev>
References: <583835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583835/commits/15127f298b32a2f291c0e9c998753ab86aa51108
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-mcp/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-mcp/default.nix b/pkgs/development/python-modules/ha-mcp/default.nix
index 89c8d205bcdd..75c1ff1c5d32 100644
--- a/pkgs/development/python-modules/ha-mcp/default.nix
+++ b/pkgs/development/python-modules/ha-mcp/default.nix
@@ -6,6 +6,7 @@
   anyio,
   authlib,
   bash,
+  certifi,
   cryptography,
   cyclopts,
   exceptiongroup,
@@ -56,7 +57,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-mcp";
-  version = "9.0.0";
+  version = "9.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -64,7 +65,7 @@ buildPythonPackage (finalAttrs: {
     repo = "ha-mcp";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-aLLnVVMvJ30OIIAQVxFc5x/TJly6DWaw8Ni/QweBwYY=";
+    hash = "sha256-IlJ/wCXITsg0yl9fugeJBozZJ2jTPymWlkRfgqaNeOM=";
   };
 
   postPatch = ''
@@ -81,6 +82,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     anyio
     authlib
+    certifi
     cryptography
     cyclopts
     exceptiongroup
