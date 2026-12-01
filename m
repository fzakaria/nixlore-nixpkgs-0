From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.217 -> 3.1.218
Date: Tue, 01 Dec 2026 07:50:16 +0000
Message-ID: <595992.patch.d3867d7dc7ba@nixpkgs.nixlore.dev>
In-Reply-To: <595992@nixpkgs.nixlore.dev>
References: <595992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595992/commits/d3867d7dc7bac9d529f98d255a1781fd581c241d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.217...3.1.218

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.218/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 89faa8e57428..8a87e2da55d7 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.217";
+  version = "3.1.218";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-M9lOCIP4gQL0DWeyTr4JW26y3dNTcMn0BOMZsEVAtgU=";
+    hash = "sha256-gkqYAdROYco+K1w/FQiAb9gvH5v1N/dpaGX9BeGAa50=";
   };
 
   build-system = [ setuptools ];
