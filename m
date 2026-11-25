From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611241 -> 0.1.202611251
Date: Wed, 25 Nov 2026 10:46:59 +0000
Message-ID: <592978.patch.0d08955ab2ad@nixpkgs.nixlore.dev>
In-Reply-To: <592978@nixpkgs.nixlore.dev>
References: <592978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592978/commits/0d08955ab2ad4c64aab1b64ca39bafa7caa9c7d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611241...v0.1.202611251

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611251
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index b67badf3ed6e..0575f3de2a44 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611241";
+  version = "0.1.202611251";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Cdtd+JpiuXGBrD1IuXRdid3fJgxqyn1JCDLIB7vW5M=";
+    hash = "sha256-/hjBJcel45lmtyzeW6qz9uO+3dY4yi8YrYevcxmT530=";
   };
 
   __darwinAllowLocalNetworking = true;
