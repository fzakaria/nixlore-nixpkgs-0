From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.166 -> 3.1.167
Date: Tue, 01 Sep 2026 05:55:25 +0000
Message-ID: <558684.patch.4dc06efeef82@nixpkgs.nixlore.dev>
In-Reply-To: <558684@nixpkgs.nixlore.dev>
References: <558684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558684/commits/4dc06efeef82479d7847b109fb0fcc7ed2ca394c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.166...3.1.167

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.167/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 6c76b5490404..d5dcbba6e22b 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.166";
+  version = "3.1.167";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-7rWzgr3H0eZLxEUATLWCXYSgKeZThj995/mwY8dHVeo=";
+    hash = "sha256-uTi2OcqYVGfWMU3SBEyLvOcbyLhlPbGjrkUBJT4xtFQ=";
   };
 
   build-system = [ setuptools ];
