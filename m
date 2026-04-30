From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202604291 -> 0.1.202604301
Date: Thu, 30 Apr 2026 06:48:52 +0000
Message-ID: <514965.patch.19c11e80d9aa@nixpkgs.nixlore.dev>
In-Reply-To: <514965@nixpkgs.nixlore.dev>
References: <514965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514965/commits/19c11e80d9aae5fa384038935504b86f1e13e675
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202604291...v0.1.202604301

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202604301
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 5c11f8fade6c..ba8d60c2fc61 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202604291";
+  version = "0.1.202604301";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0L3au82eESpqzJ2hg9SeQo2a5faVSqnQWBNydqpPUQ8=";
+    hash = "sha256-Ez2j/wLPsYSleEMdylVkbQUCs1ie9HITPatGhY0Hao0=";
   };
 
   __darwinAllowLocalNetworking = true;
