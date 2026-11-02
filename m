From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.198 -> 3.1.199
Date: Mon, 02 Nov 2026 15:58:55 +0000
Message-ID: <582292.patch.d20f5e1cc1b6@nixpkgs.nixlore.dev>
In-Reply-To: <582292@nixpkgs.nixlore.dev>
References: <582292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582292/commits/d20f5e1cc1b674f1bc14344d42e22cc5697f5e96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.198...3.1.199

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.199/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index f946d8400a82..6521bfd2e877 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.198";
+  version = "3.1.199";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-EPhCl0qFpyQNG3aghQnT9caU44u8YQJCBXmF5mEPoTI=";
+    hash = "sha256-NY10fsHDG80Vqd9uhBBOSqiimKsf5FFVdLSdV0qDcow=";
   };
 
   build-system = [ setuptools ];
