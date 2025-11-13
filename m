From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202511121 -> 0.1.202511131
Date: Thu, 13 Nov 2025 21:06:03 +0000
Message-ID: <461370.patch.b98ce967bfdc@nixpkgs.nixlore.dev>
In-Reply-To: <461370@nixpkgs.nixlore.dev>
References: <461370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461370/commits/b98ce967bfdc12be846864bb0811e79b1909cb44
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202511121...v0.1.202511131

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202511131
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4b01af4d86a7..c207e62c67c6 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202511121";
+  version = "0.1.202511131";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-N8/k/SufVCyXQ3vLo+Mj84Zj3GQsVOSZSCdiJHR43zI=";
+    hash = "sha256-CZYp04Nhd6JFzSdkfnAzAOy3pLF/EBp+JCmKNkPVLGM=";
   };
 
   __darwinAllowLocalNetworking = true;
