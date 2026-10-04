From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610031 -> 0.1.202610041
Date: Sun, 04 Oct 2026 14:06:29 +0000
Message-ID: <570154.patch.8b47ef8d4a75@nixpkgs.nixlore.dev>
In-Reply-To: <570154@nixpkgs.nixlore.dev>
References: <570154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570154/commits/8b47ef8d4a7530c56c33a3bfad11f339ead45a20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610031...v0.1.202610041

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610041
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 0c82c258f573..dec729e2a297 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610031";
+  version = "0.1.202610041";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x3AUWiWjXLYl/lLpMPBqc/Vyh8CZzZJSQHElLhutIXc=";
+    hash = "sha256-30bPtItjuf1y5F7YpUqAi/L7vAonEg2Y37UVz++T598=";
   };
 
   __darwinAllowLocalNetworking = true;
