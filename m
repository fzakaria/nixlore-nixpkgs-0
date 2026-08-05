From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608041 -> 0.1.202608051
Date: Wed, 05 Aug 2026 08:21:22 +0000
Message-ID: <549444.patch.3c7a4ccc4001@nixpkgs.nixlore.dev>
In-Reply-To: <549444@nixpkgs.nixlore.dev>
References: <549444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549444/commits/3c7a4ccc4001199804b71cb369dafc6c2230ef84
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608041...v0.1.202608051

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608051
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 9ec7a5d002a3..16fe8ed54e34 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608041";
+  version = "0.1.202608051";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q+zLaZffwn4Ytpv1zxkNMj7bVExLVIoPdGFUTAxrmJc=";
+    hash = "sha256-Ie6N6Te7OUNerGIWWn0fvvR7Lr9ZRjez03G7mCH1Un4=";
   };
 
   __darwinAllowLocalNetworking = true;
