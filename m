From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.google-cloud-artifact-registry: 1.22.0 -> 1.23.0
Date: Sun, 18 Oct 2026 23:12:33 +0000
Message-ID: <575783.patch.99526eec2ee4@nixpkgs.nixlore.dev>
In-Reply-To: <575783@nixpkgs.nixlore.dev>
References: <575783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575783/commits/99526eec2ee4bcf49cc7ddc146e9b7465d4453e8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-artifact-registry/default.nix             | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
index e345b9baff85..1c79963bfc22 100644
--- a/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
+++ b/pkgs/development/python-modules/google-cloud-artifact-registry/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-artifact-registry";
-  version = "1.22.0";
+  version = "1.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-artifact-registry-v${finalAttrs.version}";
-    hash = "sha256-M/7uDWWz4YCfxa4gyM9BaAo10iyTMvtR2MhNpdFYnis=";
+    hash = "sha256-b0FYupZU0ZNeIL9xJIqEXgg7ToRCQLjiswJ67YzX7OI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-artifact-registry";
@@ -48,6 +48,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonImportsCheck = [
+
     "google.cloud.artifactregistry"
     "google.cloud.artifactregistry_v1"
     "google.cloud.artifactregistry_v1beta2"
@@ -58,7 +59,7 @@ buildPythonPackage (finalAttrs: {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "^google-cloud-artifact-registry: v([0-9.]+)"
+        "^google-cloud-artifact-registry-v([0-9.]+)"
       ];
     };
   };
