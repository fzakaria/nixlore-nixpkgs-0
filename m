From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611061 -> 0.1.202611071
Date: Sat, 07 Nov 2026 09:36:52 +0000
Message-ID: <584356.patch.88ab9e78bd1f@nixpkgs.nixlore.dev>
In-Reply-To: <584356@nixpkgs.nixlore.dev>
References: <584356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584356/commits/88ab9e78bd1fcc129c7d1e574ec3ddfe7bccf57e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202611061...v0.1.202611071

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202611071
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index ad67b7ef523e..9cd7ad9e8cdc 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611061";
+  version = "0.1.202611071";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-otga2dNu+XFCVdRTeHVWbfgFWNUeaJw9aPvYSQvh9VE=";
+    hash = "sha256-G+upAiGrPIwuqCpO6vzWu8fLa8kmvxiStYGyh5frJUc=";
   };
 
   __darwinAllowLocalNetworking = true;
