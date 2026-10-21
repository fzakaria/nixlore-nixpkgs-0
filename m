From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.190 -> 3.1.191
Date: Wed, 21 Oct 2026 06:53:26 +0000
Message-ID: <576709.patch.ecc6d8e9572d@nixpkgs.nixlore.dev>
In-Reply-To: <576709@nixpkgs.nixlore.dev>
References: <576709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576709/commits/ecc6d8e9572d5ee26c7dbca9fa7e0d1cfa6a5ece
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.190...3.1.191

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.191/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index b332305f1b5f..c2f0a3a8d39d 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.190";
+  version = "3.1.191";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-e/b4ts6P/3v7Z7mDpyQtcbTsXBypRPWtV+VsNTUiJfI=";
+    hash = "sha256-zud7S6OTIc3ZwlVMESC1GpQjDtrpI5k0TWWEbQmLijM=";
   };
 
   build-system = [ setuptools ];
