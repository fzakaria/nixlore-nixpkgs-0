From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.200 -> 3.1.201
Date: Wed, 04 Nov 2026 13:17:22 +0000
Message-ID: <583188.patch.0d9499d721a0@nixpkgs.nixlore.dev>
In-Reply-To: <583188@nixpkgs.nixlore.dev>
References: <583188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583188/commits/0d9499d721a0f38c9476feae79d6a5647cd9b1fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.200...3.1.201

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.201/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 74ac2fb59773..2aeb36a63cff 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.200";
+  version = "3.1.201";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-wd6ozTQoDBDmGe3EEkzpGiBlWqG9HKZps9UK8sETkpk=";
+    hash = "sha256-J65lQSTdswkB4PM6IAMm1nEpO6+GUV4QCRkVdzNF/00=";
   };
 
   build-system = [ setuptools ];
