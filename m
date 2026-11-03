From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.199 -> 3.1.200
Date: Tue, 03 Nov 2026 10:00:27 +0000
Message-ID: <582620.patch.dfaf76da4009@nixpkgs.nixlore.dev>
In-Reply-To: <582620@nixpkgs.nixlore.dev>
References: <582620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582620/commits/dfaf76da4009f27b6934e51aea9aa4478a069f3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.199...3.1.200

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.200/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 6521bfd2e877..74ac2fb59773 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.199";
+  version = "3.1.200";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-NY10fsHDG80Vqd9uhBBOSqiimKsf5FFVdLSdV0qDcow=";
+    hash = "sha256-wd6ozTQoDBDmGe3EEkzpGiBlWqG9HKZps9UK8sETkpk=";
   };
 
   build-system = [ setuptools ];
