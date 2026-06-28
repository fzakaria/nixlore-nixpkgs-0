From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.opentelemetry-resourcedetector-gcp: 1.11.0a0 -> 1.12.0a0
Date: Sun, 28 Jun 2026 16:02:21 +0000
Message-ID: <536350.patch.3ac7d3d7852d@nixpkgs.nixlore.dev>
In-Reply-To: <536350@nixpkgs.nixlore.dev>
References: <536350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536350/commits/3ac7d3d7852d7db6de137e43cca81e650af4a452
X-GitHub-Login: mweinelt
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
