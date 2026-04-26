From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.iamdata: 0.1.202604251 -> 0.1.202604261
Date: Sun, 26 Apr 2026 17:56:25 +0000
Message-ID: <513753.patch.e28f77af80a6@nixpkgs.nixlore.dev>
In-Reply-To: <513753@nixpkgs.nixlore.dev>
References: <513753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513753/commits/e28f77af80a6d8277c836cd940b8198411c4b246
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202604251...v0.1.202604261

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202604261
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 7096aeebe956..e232a34940bb 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202604251";
+  version = "0.1.202604261";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nKFt32gK7SYyKoMxy28QDM2YySglu6ftpgcDWUwo28Y=";
+    hash = "sha256-5PmZkabNxJs9AgndJgSGL6TqWJY+86WTaVIeBugcm28=";
   };
 
   __darwinAllowLocalNetworking = true;
