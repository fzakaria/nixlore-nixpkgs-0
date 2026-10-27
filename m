From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610261 -> 0.1.202610271
Date: Tue, 27 Oct 2026 08:05:49 +0000
Message-ID: <579575.patch.bb5d0d066406@nixpkgs.nixlore.dev>
In-Reply-To: <579575@nixpkgs.nixlore.dev>
References: <579575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579575/commits/bb5d0d066406e6aeca66054c7f209227dfa5b2ab
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610261...v0.1.202610271

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610271
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index effd456aa8fe..02954a724ff1 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610261";
+  version = "0.1.202610271";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UlYNRTxJfSWC6hZ9FHtOKuK9ZXuZ3WgFyx8xSkE3KWU=";
+    hash = "sha256-MdlDpv4OwICqpB/ki7slqpavNW52UMjVEwz+e7gpWN0=";
   };
 
   __darwinAllowLocalNetworking = true;
