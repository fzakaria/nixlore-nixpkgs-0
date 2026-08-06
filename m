From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608051 -> 0.1.202608061
Date: Thu, 06 Aug 2026 06:58:19 +0000
Message-ID: <549780.patch.9161ec9e3b22@nixpkgs.nixlore.dev>
In-Reply-To: <549780@nixpkgs.nixlore.dev>
References: <549780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549780/commits/9161ec9e3b2214bba78fb34cf6b476b0dfb71bf5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608051...v0.1.202608061

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608061
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 16fe8ed54e34..46bb790ca0bf 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608051";
+  version = "0.1.202608061";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ie6N6Te7OUNerGIWWn0fvvR7Lr9ZRjez03G7mCH1Un4=";
+    hash = "sha256-fVC5iKfCa0hPYftbS4HGZxyHtl2WiX1dC349lLdx/v8=";
   };
 
   __darwinAllowLocalNetworking = true;
