From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iamdata: 0.1.202512141 -> 0.1.202512151
Date: Mon, 15 Dec 2025 22:54:47 +0000
Message-ID: <471174.patch.814a889370ca@nixpkgs.nixlore.dev>
In-Reply-To: <471174@nixpkgs.nixlore.dev>
References: <471174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471174/commits/814a889370ca5efcb303b9f1d56126a97ec8cd12
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202512141...v0.1.202512151

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202512151
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index cb5073d601e5..adbe47428664 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "iamdata";
-  version = "0.1.202512141";
+  version = "0.1.202512151";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${version}";
-    hash = "sha256-NUtxqvCrsnBxoFOHBbqT8HZBBICsEuq17XGhz7XI3yo=";
+    hash = "sha256-obo2qxRHVijBDV4JHpjDv+PKRPB/7LonOABUrrEXifw=";
   };
 
   __darwinAllowLocalNetworking = true;
