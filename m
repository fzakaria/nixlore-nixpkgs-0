From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610041 -> 0.1.202610051
Date: Mon, 05 Oct 2026 06:52:05 +0000
Message-ID: <570406.patch.69ca9bcf7e4a@nixpkgs.nixlore.dev>
In-Reply-To: <570406@nixpkgs.nixlore.dev>
References: <570406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570406/commits/69ca9bcf7e4a010616706c320536521f664c91d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610041...v0.1.202610051

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610051
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index dec729e2a297..efe3b25bed13 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610041";
+  version = "0.1.202610051";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-30bPtItjuf1y5F7YpUqAi/L7vAonEg2Y37UVz++T598=";
+    hash = "sha256-oulL6qxBturGr41eExD/l8xldTX6BpiljDNlAkncyRo=";
   };
 
   __darwinAllowLocalNetworking = true;
