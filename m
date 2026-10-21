From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tencentcloud-sdk-python: 3.1.188 -> 3.1.190
Date: Wed, 21 Oct 2026 06:53:25 +0000
Message-ID: <576709.patch.7c5ee0f37186@nixpkgs.nixlore.dev>
In-Reply-To: <576709@nixpkgs.nixlore.dev>
References: <576709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576709/commits/7c5ee0f371865167c925d6749beed8c7f67c02d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.188...3.1.190

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.190/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 221f1b904286..b332305f1b5f 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.188";
+  version = "3.1.190";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-QjmD0EwOvtkkKB94UlfxFB5DYEKUF57ARN8biJLVGFc=";
+    hash = "sha256-e/b4ts6P/3v7Z7mDpyQtcbTsXBypRPWtV+VsNTUiJfI=";
   };
 
   build-system = [ setuptools ];
