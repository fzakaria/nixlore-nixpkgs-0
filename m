From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.187 -> 3.1.188
Date: Mon, 12 Oct 2026 08:42:17 +0000
Message-ID: <573111.patch.de52f21142e0@nixpkgs.nixlore.dev>
In-Reply-To: <573111@nixpkgs.nixlore.dev>
References: <573111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573111/commits/de52f21142e05840ae08ae7349665f9e9acd212c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.187...3.1.188

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.188/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index a3e0b0e374e6..221f1b904286 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.187";
+  version = "3.1.188";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-Ql1Wvi32/PLpLigA9s9xkGCvYdd11y2KAdzR2ONcYR0=";
+    hash = "sha256-QjmD0EwOvtkkKB94UlfxFB5DYEKUF57ARN8biJLVGFc=";
   };
 
   build-system = [ setuptools ];
