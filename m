From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.165 -> 3.1.166
Date: Thu, 27 Aug 2026 08:35:38 +0000
Message-ID: <556965.patch.e68e4cbcd319@nixpkgs.nixlore.dev>
In-Reply-To: <556965@nixpkgs.nixlore.dev>
References: <556965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556965/commits/e68e4cbcd319fc2b0a4b0352f3cade5010dd6c26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.165...3.1.166

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.166/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 663af3c3403f..6c76b5490404 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.165";
+  version = "3.1.166";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-yNhBFAMsw9nZxGgMOjKxnKbUHS67Vf+aAIEnj6FPUJs=";
+    hash = "sha256-7rWzgr3H0eZLxEUATLWCXYSgKeZThj995/mwY8dHVeo=";
   };
 
   build-system = [ setuptools ];
