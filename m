From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610061 -> 0.1.202610071
Date: Wed, 07 Oct 2026 05:39:41 +0000
Message-ID: <571183.patch.98535d9eaaea@nixpkgs.nixlore.dev>
In-Reply-To: <571183@nixpkgs.nixlore.dev>
References: <571183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571183/commits/98535d9eaaeabd6104fa2c734dda8b8c743d3f91
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610061...v0.1.202610071

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610071
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 1fac8f8fb588..75e23b04e1e0 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610061";
+  version = "0.1.202610071";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PPTBpcEAxXLCqkd+ZKVQaZ4n68f3icyy5YtyrBDCoJ0=";
+    hash = "sha256-asEqtdkaXmDhKnvbn63xZ/JrT6RBdus+bSs5tMAOYyA=";
   };
 
   __darwinAllowLocalNetworking = true;
