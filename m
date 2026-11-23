From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611221 -> 0.1.202611231
Date: Mon, 23 Nov 2026 08:14:52 +0000
Message-ID: <592007.patch.a04a1f633b42@nixpkgs.nixlore.dev>
In-Reply-To: <592007@nixpkgs.nixlore.dev>
References: <592007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592007/commits/a04a1f633b4248c2f5630ad7450bf7247ecd2a6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611221...v0.1.202611231

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611231
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 732231977e77..823faa9c1cab 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611221";
+  version = "0.1.202611231";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MPjkcRAp23X9+bKf64J15jGgvzzq64F1EZu4FnK1WD0=";
+    hash = "sha256-/XXMvdNzhvFmUcKNrZrXpHKd0WSYSVCQwu9bUDvgwhY=";
   };
 
   __darwinAllowLocalNetworking = true;
