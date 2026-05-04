From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentelemetry-resourcedetector-gcp: 1.11.0a0 -> 1.12.0a0
Date: Mon, 04 May 2026 02:36:03 +0000
Message-ID: <516310.patch.61feeb4812b7@nixpkgs.nixlore.dev>
In-Reply-To: <516310@nixpkgs.nixlore.dev>
References: <516310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516310/commits/61feeb4812b76cbdf3b5b723ccb4b2da243cd31f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-resourcedetector-gcp/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
index 02b3917a0cfa..88a8a3c99de4 100644
--- a/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-resourcedetector-gcp/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opentelemetry-resourcedetector-gcp";
-  version = "1.11.0a0";
+  version = "1.12.0a0";
   pyproject = true;
 
   # Use PyPi instead of GitHub because the GitHub tags are inaccurate
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "opentelemetry_resourcedetector_gcp";
     inherit (finalAttrs) version;
-    hash = "sha256-kVodb9FdrKnu3T/FKw9wU3UFTy7xQOLnprTMqVpHzbE=";
+    hash = "sha256-1eP3goOicuuSVH4Au+/0W3Myo0rnkacKtOuoGvm8O68=";
   };
 
   build-system = [ setuptools ];
