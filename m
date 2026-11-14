From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202611121 -> 0.1.202611141
Date: Sat, 14 Nov 2026 08:33:54 +0000
Message-ID: <588020.patch.c355ec105e42@nixpkgs.nixlore.dev>
In-Reply-To: <588020@nixpkgs.nixlore.dev>
References: <588020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588020/commits/c355ec105e42ae599057d7bf6005a1e9e289920f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611121...v0.1.202611141

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611141
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 4e31be9996b2..e410d896e98c 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611121";
+  version = "0.1.202611141";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u0jFq9cAm9aBHoQKWXVqyR6nQrfHzrRF+Tnroio3nDM=";
+    hash = "sha256-fjOQwj09cvCeY6/1FXMHZXZnN6osEl18Vhi5FGFYO0A=";
   };
 
   __darwinAllowLocalNetworking = true;
