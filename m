From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-secret-manager: 2.29.0 -> 2.30.0
Date: Thu, 23 Jul 2026 20:53:08 +0000
Message-ID: <545025.patch.a9ccaf6a84f8@nixpkgs.nixlore.dev>
In-Reply-To: <545025@nixpkgs.nixlore.dev>
References: <545025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545025/commits/a9ccaf6a84f835b89e7623d203aa3861055eed08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-secret-manager/default.nix               | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
index 0d5ab5be94f9..8a70def7de10 100644
--- a/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-secret-manager/default.nix
@@ -3,7 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   google-api-core,
+  google-auth,
   grpc-google-iam-v1,
+  grpcio,
   proto-plus,
   protobuf,
   pytest-asyncio,
@@ -13,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-secret-manager";
-  version = "2.29.0";
+  version = "2.30.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_secret_manager";
     inherit version;
-    hash = "sha256-7mQTOvj9s3gK/7ZexszxCrFaARPY7eujiGZfS+h84b4=";
+    hash = "sha256-JuyHc3cxtIP3+VwmqMereeIstmMXyVAG5/aYXbxDyKI=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +32,9 @@ buildPythonPackage rec {
 
   dependencies = [
     google-api-core
+    google-auth
     grpc-google-iam-v1
+    grpcio
     proto-plus
     protobuf
   ]
