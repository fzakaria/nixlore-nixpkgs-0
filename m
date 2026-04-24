From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tencentcloud-sdk-python: 3.1.84 -> 3.1.85
Date: Fri, 24 Apr 2026 09:02:09 +0000
Message-ID: <513027.patch.c4556b25f3da@nixpkgs.nixlore.dev>
In-Reply-To: <513027@nixpkgs.nixlore.dev>
References: <513027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513027/commits/c4556b25f3da646e0a348ba2e22bb9f7c16c659d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.84...3.1.85

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.85/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index ad29321cb84f..c4467b850b73 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.84";
+  version = "3.1.85";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-nBI2PXgbXNqutstWGuT199OYbbS/Iy9aLGJK3B1s83w=";
+    hash = "sha256-8uJNo4gDUlY4oX1cMrJtrwGYc0la2nac+rjHBRoPAj8=";
   };
 
   build-system = [ setuptools ];
