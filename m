From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610121 -> 0.1.202610131
Date: Tue, 13 Oct 2026 06:40:42 +0000
Message-ID: <573507.patch.c0a41204070b@nixpkgs.nixlore.dev>
In-Reply-To: <573507@nixpkgs.nixlore.dev>
References: <573507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573507/commits/c0a41204070b175f7de416178c803168e9eae4e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610121...v0.1.202610131

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610131
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index efdc308567dc..65c7035e0b93 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610121";
+  version = "0.1.202610131";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gnEBwF59Togpaow3mLO3U6nmCMuWQya3hIV4o+QrtAQ=";
+    hash = "sha256-HDVx1FSV4EVKGQN4loPC4zFq7k+4684FPrkygG5O0vE=";
   };
 
   __darwinAllowLocalNetworking = true;
