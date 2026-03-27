From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-storage-control: 1.10.0 -> 1.11.0
Date: Fri, 27 Mar 2026 18:30:23 +0000
Message-ID: <504191.patch.16052058628a@nixpkgs.nixlore.dev>
In-Reply-To: <504191@nixpkgs.nixlore.dev>
References: <504191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504191/commits/16052058628a94436eb8a32105d4c8d351b46519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/google-cloud-python/compare/google-cloud-storage-control-v1.10.0...google-cloud-storage-control-v1.11.0

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-storage-control-v1.11.0/packages/google-cloud-storage-control/CHANGELOG.md
---
 .../google-cloud-storage-control/default.nix              | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-storage-control/default.nix b/pkgs/development/python-modules/google-cloud-storage-control/default.nix
index 531a2a891ea2..3d814b8c9b82 100644
--- a/pkgs/development/python-modules/google-cloud-storage-control/default.nix
+++ b/pkgs/development/python-modules/google-cloud-storage-control/default.nix
@@ -16,24 +16,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-storage-control";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-cloud-python";
     tag = "google-cloud-storage-control-v${finalAttrs.version}";
-    hash = "sha256-dgQdfHyGHwdEaJllbz97J/xW4Y0LrpE6ad6LRdax1G4=";
+    hash = "sha256-uUBId7RxVfOPtemZYUqJXd4hw2/CU2cogZL39MrKehk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-storage-control";
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
-
   dependencies = [
     google-api-core
     google-auth
