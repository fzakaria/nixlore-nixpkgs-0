From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.221 -> 3.1.222
Date: Sun, 06 Dec 2026 23:57:57 +0000
Message-ID: <598514.patch.c3898a07fafa@nixpkgs.nixlore.dev>
In-Reply-To: <598514@nixpkgs.nixlore.dev>
References: <598514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598514/commits/c3898a07fafaa4bfa742e8889faa93ec6fdb6aec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.221...3.1.222

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.222/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index a6631361696c..6e3ef998f426 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.221";
+  version = "3.1.222";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-hrFp+4LBWAJyZtrEHLuZexttW1W4o9YMNkqJjwUidVU=";
+    hash = "sha256-GGiLC4lJmb/jYG7wgMHD/TTet7cBa0iNu7UDQTIAKBk=";
   };
 
   build-system = [ setuptools ];
