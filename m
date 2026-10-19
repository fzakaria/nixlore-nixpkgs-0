From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202610171 -> 0.1.202610181
Date: Mon, 19 Oct 2026 20:37:19 +0000
Message-ID: <576111.patch.c78c281a9799@nixpkgs.nixlore.dev>
In-Reply-To: <576111@nixpkgs.nixlore.dev>
References: <576111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576111/commits/c78c281a97995affc484994d5a4036af50effc52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610171...v0.1.202610181

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610181
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index ab6819053a5b..87a54b245914 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610171";
+  version = "0.1.202610181";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X/mLB9vRvAKyN8v1jndR8qflEjiSoEP+k1/JXTAD5/0=";
+    hash = "sha256-PCaQ7/oBaiuf3+icUWifEZc6PzR0VN4RIas1GaVo2rc=";
   };
 
   __darwinAllowLocalNetworking = true;
