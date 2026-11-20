From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611181 -> 0.1.202611201
Date: Fri, 20 Nov 2026 19:31:44 +0000
Message-ID: <590974.patch.72b6079bd2d1@nixpkgs.nixlore.dev>
In-Reply-To: <590974@nixpkgs.nixlore.dev>
References: <590974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590974/commits/72b6079bd2d18b869d68b4ca1a7631e8d5e596ad
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611181...v0.1.202611201

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611201
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 1c90e8df29c0..87e96122a1c0 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611181";
+  version = "0.1.202611201";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WaHv3hM3w8JCUOtu+asb7ugBMkpVViVA044qXG6VQRY=";
+    hash = "sha256-gegJ0R4Wlb1LqhlLYKFxALse+cJEtWpV6A5QndiB0cI=";
   };
 
   __darwinAllowLocalNetworking = true;
