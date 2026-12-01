From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.boto3-stubs: 1.44.13 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:15 +0000
Message-ID: <595994.patch.452a239b96a5@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/452a239b96a539483e539eb2a723f6527252307b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 3dc71b123af0..4e661c4c3809 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.13";
+  version = "1.44.15";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-d8DFq6dXSSwaK8ucWO+uMqzm+LiiwiNABlh21RFb234=";
+    hash = "sha256-Ue+1WzvrBgrMJqxtkdL8CNetyfVQsn0wniO5QUjApao=";
   };
 
   build-system = [ setuptools ];
