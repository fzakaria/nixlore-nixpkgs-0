From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.202 -> 3.1.203
Date: Fri, 06 Nov 2026 09:34:58 +0000
Message-ID: <583940.patch.369a088053f7@nixpkgs.nixlore.dev>
In-Reply-To: <583940@nixpkgs.nixlore.dev>
References: <583940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583940/commits/369a088053f72d75bba3c22c1058d2af98b6ae59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.202...3.1.203

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.203/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 079c6dcd65a1..5e6b23f66690 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.202";
+  version = "3.1.203";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-VT6MZ18JT1CgQjpWK7NnRcm09Hu4ql2zgeiwo+fE540=";
+    hash = "sha256-LPH1uqX/ffneFA+DyYuJe6Zm+JlkrE48XYW8FY69n2c=";
   };
 
   build-system = [ setuptools ];
