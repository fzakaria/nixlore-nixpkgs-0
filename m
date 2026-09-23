From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tencentcloud-sdk-python: 3.1.178 -> 3.1.179
Date: Wed, 23 Sep 2026 06:41:27 +0000
Message-ID: <566089.patch.49b7caf88bcf@nixpkgs.nixlore.dev>
In-Reply-To: <566089@nixpkgs.nixlore.dev>
References: <566089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566089/commits/49b7caf88bcff47c50f845405c668daa290f2f7d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.178...3.1.179

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.179/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index db78c8c2bf39..6fd343799825 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.178";
+  version = "3.1.179";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-WduJ/tyGRr0wDOouNEQHkYG4uytNLBrYwkjMhbuBUhY=";
+    hash = "sha256-iW+c/siZ2ICcaaTjnfqYyFjsHToByD+yLxf7ywR/gQA=";
   };
 
   build-system = [ setuptools ];
