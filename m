From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202611171 -> 0.1.202611181
Date: Wed, 18 Nov 2026 20:37:22 +0000
Message-ID: <590059.patch.4184189f911b@nixpkgs.nixlore.dev>
In-Reply-To: <590059@nixpkgs.nixlore.dev>
References: <590059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590059/commits/4184189f911b0e390964e1f78c5700610673b8d8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/act-security-labs/iam-data-python/compare/v0.1.202611171...v0.1.202611181

Changelog: https://github.com/act-security-labs/iam-data-python/releases/tag/v0.1.202611181
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 3d5d4ba5321c..1c90e8df29c0 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202611171";
+  version = "0.1.202611181";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "act-security-labs";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ktkmX3Lfe/16/i1xOdx+rWe7tQH+X0mzVPUiySLhzFQ=";
+    hash = "sha256-WaHv3hM3w8JCUOtu+asb7ugBMkpVViVA044qXG6VQRY=";
   };
 
   __darwinAllowLocalNetworking = true;
