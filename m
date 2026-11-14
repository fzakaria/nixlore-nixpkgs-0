From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202611111 -> 0.1.202611121
Date: Sat, 14 Nov 2026 08:33:53 +0000
Message-ID: <588020.patch.46471f8c59e5@nixpkgs.nixlore.dev>
In-Reply-To: <588020@nixpkgs.nixlore.dev>
References: <588020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588020/commits/46471f8c59e5f500fb1da1e858069749c3aeeee2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611111...v0.1.202611121

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611121
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 758702e31394..4e31be9996b2 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611111";
+  version = "0.1.202611121";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gLCZXJBOvH6eb2BS07Z3r9s5q1u23nRTpSwmx49C7lQ=";
+    hash = "sha256-u0jFq9cAm9aBHoQKWXVqyR6nQrfHzrRF+Tnroio3nDM=";
   };
 
   __darwinAllowLocalNetworking = true;
