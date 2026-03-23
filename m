From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mistralai: 2.0.4 -> 2.1.3
Date: Mon, 23 Mar 2026 21:10:42 +0000
Message-ID: <502821.patch.d419e9072bdb@nixpkgs.nixlore.dev>
In-Reply-To: <502821@nixpkgs.nixlore.dev>
References: <502821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502821/commits/d419e9072bdb913c139d0ab7a24ada21e969effa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mistralai/client-python/compare/v2.0.4...v2.1.3

Changelog: https://github.com/mistralai/client-python/blob/v2.1.3/RELEASES.md
---
 pkgs/development/python-modules/mistralai/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 7c7e0e75e04e..72b4cec190eb 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   eval-type-backport,
   httpx,
+  jsonpath-python,
   opentelemetry-api,
   opentelemetry-semantic-conventions,
   pydantic,
@@ -29,14 +30,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai";
-  version = "2.0.4";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "client-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SLPLj9rp8TTOSE3ldobBFU1+MpffzH1Bpshw+7LLUvU=";
+    hash = "sha256-d6z8l7h8PVPV72Phbb7zPg4pyhxcXA/V5q1Ao+Jtgms=";
   };
 
   preBuild = ''
@@ -53,6 +54,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     eval-type-backport
     httpx
+    jsonpath-python
     opentelemetry-api
     opentelemetry-semantic-conventions
     pydantic
