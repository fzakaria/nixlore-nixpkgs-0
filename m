From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202605151 -> 0.1.202605161
Date: Sun, 17 May 2026 21:21:33 +0000
Message-ID: <521377.patch.d5e9208e92c7@nixpkgs.nixlore.dev>
In-Reply-To: <521377@nixpkgs.nixlore.dev>
References: <521377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521377/commits/d5e9208e92c7e8f86a8e7a4f932f535feeaecbbd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202605151...v0.1.202605161

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202605161
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 491b3754b8ce..7bee62f6382d 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202605151";
+  version = "0.1.202605161";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kfdMiKFSnsuD5A8VBjH7ZCQB1SqoorV0feOPHVYWivE=";
+    hash = "sha256-yFoAy+jtvHyEngFKAisA8esRKdJNJqG4WDF9uWykaQk=";
   };
 
   __darwinAllowLocalNetworking = true;
