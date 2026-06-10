From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202606091 -> 0.1.202606101
Date: Wed, 10 Jun 2026 16:41:07 +0000
Message-ID: <530422.patch.0e350a6ed064@nixpkgs.nixlore.dev>
In-Reply-To: <530422@nixpkgs.nixlore.dev>
References: <530422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530422/commits/0e350a6ed0645227c48c5303911fa6ee0898d80a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202606091...v0.1.202606101

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202606101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 9a6f00940a20..555f5afc4ada 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202606091";
+  version = "0.1.202606101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y59bu/zvuhsnCEyABnCN0MJMPTAMXPC1CzrPQajT7lk=";
+    hash = "sha256-tEa1DRwZyh8ZY0yfzvYHReSZH/Cyt4xP0K6pO5NKtzI=";
   };
 
   __darwinAllowLocalNetworking = true;
