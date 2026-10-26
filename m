From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610251 -> 0.1.202610261
Date: Mon, 26 Oct 2026 08:53:26 +0000
Message-ID: <579140.patch.aca4838290ab@nixpkgs.nixlore.dev>
In-Reply-To: <579140@nixpkgs.nixlore.dev>
References: <579140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579140/commits/aca4838290ab6ddc149e0082243bff18dd6dea59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610251...v0.1.202610261

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610261
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index da2f0caebd08..effd456aa8fe 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610251";
+  version = "0.1.202610261";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LIP5heH/i9QxFmFwH0XBwCen11pcn3Kz9zG6ov9Wf0k=";
+    hash = "sha256-UlYNRTxJfSWC6hZ9FHtOKuK9ZXuZ3WgFyx8xSkE3KWU=";
   };
 
   __darwinAllowLocalNetworking = true;
