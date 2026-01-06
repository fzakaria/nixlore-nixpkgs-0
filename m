From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202601051 -> 0.1.202601061
Date: Tue, 06 Jan 2026 08:07:52 +0000
Message-ID: <477380.patch.7db69213128c@nixpkgs.nixlore.dev>
In-Reply-To: <477380@nixpkgs.nixlore.dev>
References: <477380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477380/commits/7db69213128ce81a4a9b467b7512ca391bbfd6c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202601051...v0.1.202601061

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202601061
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 61168ec51802..9afc3e1887f3 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202601051";
+  version = "0.1.202601061";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zCFUaPVocCvFH3eWdfufWHDsgN/ewW/hKoS9D/XnInU=";
+    hash = "sha256-h3+HGFHpmc5nIf/8tFm2xNiismIF3l7Hbzdvz6trvDI=";
   };
 
   __darwinAllowLocalNetworking = true;
