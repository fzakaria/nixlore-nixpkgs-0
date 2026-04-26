From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202604261 -> 0.1.202604271
Date: Sun, 26 Apr 2026 17:56:26 +0000
Message-ID: <513753.patch.ad9a4655d2f2@nixpkgs.nixlore.dev>
In-Reply-To: <513753@nixpkgs.nixlore.dev>
References: <513753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513753/commits/ad9a4655d2f2dea660facd61dab64e265e661e4c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202604261...v0.1.202604271

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202604271
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index e232a34940bb..060ad122b126 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202604261";
+  version = "0.1.202604271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5PmZkabNxJs9AgndJgSGL6TqWJY+86WTaVIeBugcm28=";
+    hash = "sha256-WKbjXsBprC/z4FFRaEztdGCRKdZ926muGUM6tCxLXu0=";
   };
 
   __darwinAllowLocalNetworking = true;
