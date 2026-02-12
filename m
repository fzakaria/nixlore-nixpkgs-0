From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mistralai: 1.12.0 -> 1.12.2
Date: Thu, 12 Feb 2026 17:18:07 +0000
Message-ID: <489856.patch.7c35371bacb6@nixpkgs.nixlore.dev>
In-Reply-To: <489856@nixpkgs.nixlore.dev>
References: <489856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489856/commits/7c35371bacb69feb61688965c3a44024bfffc7f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistralai/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 116c783435c4..eb340788d90d 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -9,12 +9,10 @@
   # dependencies
   eval-type-backport,
   httpx,
-  httpcore,
   invoke,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
   opentelemetry-sdk,
-  opentelemetry-semantic-conventions,
   pydantic,
   python-dateutil,
   pyyaml,
@@ -33,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai";
-  version = "1.12.0";
+  version = "1.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "client-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6OAMNlOLaa1GYkdA4zX/cUc3lX2T1VbuMZ6f9SshEt8=";
+    hash = "sha256-95aHaZx4nZjqX456CGB7gAeoxkMu4tN7TMUbmxajgKU=";
   };
 
   preBuild = ''
@@ -53,7 +51,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [
     "opentelemetry-exporter-otlp-proto-http"
-    "opentelemetry-semantic-conventions"
   ];
   dependencies = [
     eval-type-backport
@@ -62,7 +59,6 @@ buildPythonPackage (finalAttrs: {
     opentelemetry-api
     opentelemetry-exporter-otlp-proto-http
     opentelemetry-sdk
-    opentelemetry-semantic-conventions
     pydantic
     python-dateutil
     pyyaml
