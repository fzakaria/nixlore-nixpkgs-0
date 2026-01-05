From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.iamdata: 0.1.202601041 -> 0.1.202601051
Date: Mon, 05 Jan 2026 10:43:10 +0000
Message-ID: <477104.patch.9c054c1d2138@nixpkgs.nixlore.dev>
In-Reply-To: <477104@nixpkgs.nixlore.dev>
References: <477104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477104/commits/9c054c1d21384c60f1c1770d58cac54a0de7c80e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202601041...v0.1.202601051

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202601051
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 54cd7678e575..36cec0aec86d 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202601041";
+  version = "0.1.202601051";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-lyLGvw3/V+1vB5+HECJlgeqRu6Eu4e1wjZA/x5P1qmw=";
+    hash = "sha256-zCFUaPVocCvFH3eWdfufWHDsgN/ewW/hKoS9D/XnInU=";
   };
 
   __darwinAllowLocalNetworking = true;
