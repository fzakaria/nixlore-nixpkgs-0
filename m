From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.google-cloud-error-reporting: 1.14.0 -> 1.17.0
Date: Tue, 01 Dec 2026 00:03:57 +0000
Message-ID: <595869.patch.b9acd7ca761a@nixpkgs.nixlore.dev>
In-Reply-To: <595869@nixpkgs.nixlore.dev>
References: <595869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595869/commits/b9acd7ca761a6375470c68ec234b1cc6211c8fb8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-error-reporting/default.nix              | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index f14fbbba49d3..623e62a8898e 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -8,7 +8,9 @@
 
   # dependencies
   google-api-core,
+  google-auth,
   google-cloud-logging,
+  grpcio,
   proto-plus,
   protobuf,
 
@@ -25,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-error-reporting";
-  version = "1.14.0";
+  version = "1.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-error-reporting-v${finalAttrs.version}";
-    hash = "sha256-xZi39AKlfJJTkRiy7tCNxUKMTA/9RDcYyOa7ZucaBBM=";
+    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-error-reporting";
@@ -43,7 +45,9 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     google-api-core
+    google-auth
     google-cloud-logging
+    grpcio
     proto-plus
     protobuf
   ]
