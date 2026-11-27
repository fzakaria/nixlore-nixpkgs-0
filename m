From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611251 -> 0.1.202611271
Date: Fri, 27 Nov 2026 07:38:38 +0000
Message-ID: <594000.patch.5ff0daab036d@nixpkgs.nixlore.dev>
In-Reply-To: <594000@nixpkgs.nixlore.dev>
References: <594000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594000/commits/5ff0daab036dd936be89d595a88be2c1e83f5b23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611251...v0.1.202611271

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611271
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 0575f3de2a44..64777cc5169f 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611251";
+  version = "0.1.202611271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/hjBJcel45lmtyzeW6qz9uO+3dY4yi8YrYevcxmT530=";
+    hash = "sha256-5l5IaN3Je2ckkwSgSLxcs5uEmlNiVL6z++MZGOR/LbY=";
   };
 
   __darwinAllowLocalNetworking = true;
