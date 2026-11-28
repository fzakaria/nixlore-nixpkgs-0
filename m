From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611271 -> 0.1.202611281
Date: Sat, 28 Nov 2026 08:15:33 +0000
Message-ID: <594488.patch.f1dd3060d5f6@nixpkgs.nixlore.dev>
In-Reply-To: <594488@nixpkgs.nixlore.dev>
References: <594488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594488/commits/f1dd3060d5f61f4fee92eb44a410fdf103324ef6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611271...v0.1.202611281

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611281
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 64777cc5169f..b8802ccfb79b 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611271";
+  version = "0.1.202611281";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5l5IaN3Je2ckkwSgSLxcs5uEmlNiVL6z++MZGOR/LbY=";
+    hash = "sha256-Fw8MeoENpjqKO4+zXfRFCjmMGsw3KiRL2d4e+QYm5yE=";
   };
 
   __darwinAllowLocalNetworking = true;
