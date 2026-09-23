From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202609211 -> 0.1.202609221
Date: Wed, 23 Sep 2026 06:41:02 +0000
Message-ID: <566088.patch.3b85bddf066c@nixpkgs.nixlore.dev>
In-Reply-To: <566088@nixpkgs.nixlore.dev>
References: <566088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566088/commits/3b85bddf066c5eb64d41b7e97f11a397b387f3ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202609211...v0.1.202609221

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202609221
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 3458339ce530..b836e25dc340 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202609211";
+  version = "0.1.202609221";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4q8CVQ+w+UMTBHX/eJPno0SP5bUpvmDmbnree2AtbEQ=";
+    hash = "sha256-1pkOa2qEYEA3nO475r6UEKbrzQ4XOcw4F4PlKRnbycg=";
   };
 
   __darwinAllowLocalNetworking = true;
