From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202602221 -> 0.1.202602231
Date: Tue, 24 Feb 2026 07:57:11 +0000
Message-ID: <493593.patch.4fba40055e14@nixpkgs.nixlore.dev>
In-Reply-To: <493593@nixpkgs.nixlore.dev>
References: <493593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493593/commits/4fba40055e14a093ea04e04950966473c6b73a21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202602221...v0.1.202602231

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202602231
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index d2d6d91078fd..affb10043e66 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202602221";
+  version = "0.1.202602231";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KvNyKluF+xKaGRcommJYZcnFetOdBZUhEcIx6YjM2y8=";
+    hash = "sha256-lfcDZ3+fLEWywQNUP98auYGOPCmFHDumsCqy+S8ERq0=";
   };
 
   __darwinAllowLocalNetworking = true;
