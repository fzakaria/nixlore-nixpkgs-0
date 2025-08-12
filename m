From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tencentcloud-sdk-python: 3.0.1441 -> 3.0.1442
Date: Tue, 12 Aug 2025 21:57:55 +0000
Message-ID: <433215.patch.6d9c73202290@nixpkgs.nixlore.dev>
In-Reply-To: <433215@nixpkgs.nixlore.dev>
References: <433215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433215/commits/6d9c73202290e4f77127811efa57ace7e9d64ed2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/refs/tags/3.0.1441...refs/tags/3.0.1442

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.0.1442/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 548ad3d9d1c8..f39ffd0fd75a 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "tencentcloud-sdk-python";
-  version = "3.0.1441";
+  version = "3.0.1442";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = version;
-    hash = "sha256-c0F2Rtji70JM5IQsaGja69ZbZQyKPQlzJLfv3lft28U=";
+    hash = "sha256-y1bPpU3+Jc6ZvMcdSqIP7+KAIwDiOHItINaHnEaJ3Qc=";
   };
 
   build-system = [ setuptools ];
