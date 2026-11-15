From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611141 -> 0.1.202611151
Date: Sun, 15 Nov 2026 11:28:13 +0000
Message-ID: <588558.patch.073e5477319d@nixpkgs.nixlore.dev>
In-Reply-To: <588558@nixpkgs.nixlore.dev>
References: <588558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588558/commits/073e5477319dcefb1a372d26a324f4482bc155d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611141...v0.1.202611151

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611151
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e410d896e98c..882da81453ba 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611141";
+  version = "0.1.202611151";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fjOQwj09cvCeY6/1FXMHZXZnN6osEl18Vhi5FGFYO0A=";
+    hash = "sha256-Bd6M8Z0MDhhGVqnFjtO7UBf4mRENp/lT9pVIpB+VBMA=";
   };
 
   __darwinAllowLocalNetworking = true;
