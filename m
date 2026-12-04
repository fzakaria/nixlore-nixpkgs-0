From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.220 -> 3.1.221
Date: Fri, 04 Dec 2026 07:53:41 +0000
Message-ID: <597389.patch.7ec3d30d2a50@nixpkgs.nixlore.dev>
In-Reply-To: <597389@nixpkgs.nixlore.dev>
References: <597389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597389/commits/7ec3d30d2a50084b508d6e38b9010ad2a24fc409
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.220...3.1.221

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.221/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index e8166e934f51..a6631361696c 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.220";
+  version = "3.1.221";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-jcu52uB0QhRZ3BYmaFz95FOIAqaXsmUiNjO32jrtY9o=";
+    hash = "sha256-hrFp+4LBWAJyZtrEHLuZexttW1W4o9YMNkqJjwUidVU=";
   };
 
   build-system = [ setuptools ];
