From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202608291 -> 0.1.202608301
Date: Mon, 31 Aug 2026 06:20:06 +0000
Message-ID: <558254.patch.3d75b68ac520@nixpkgs.nixlore.dev>
In-Reply-To: <558254@nixpkgs.nixlore.dev>
References: <558254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558254/commits/3d75b68ac520bf5bf06c26e04a90cbd53ade0b90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608291...v0.1.202608301

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608301
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 6c972f1db2c7..c53c49d7add1 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608291";
+  version = "0.1.202608301";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SuoWa7ZOuY89GgOKjscYEtiNst7Dv0jO3dm24kGpAd8=";
+    hash = "sha256-SXfjqtXVlLTpFmsutSUm6Xu23Klw10wzrCzNTtNSBA4=";
   };
 
   __darwinAllowLocalNetworking = true;
