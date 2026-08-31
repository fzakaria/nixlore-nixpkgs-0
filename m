From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202608301 -> 0.1.202608311
Date: Mon, 31 Aug 2026 06:20:07 +0000
Message-ID: <558254.patch.b94a80edcea4@nixpkgs.nixlore.dev>
In-Reply-To: <558254@nixpkgs.nixlore.dev>
References: <558254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558254/commits/b94a80edcea4821039197bbed12a2e5f4bd3f2d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608301...v0.1.202608311

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202608311
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index c53c49d7add1..a99bea1d9a30 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608301";
+  version = "0.1.202608311";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SXfjqtXVlLTpFmsutSUm6Xu23Klw10wzrCzNTtNSBA4=";
+    hash = "sha256-VRQ3QdQ9r0QW5j/jSsO27UJhkDXASdeqxhKRijphV4I=";
   };
 
   __darwinAllowLocalNetworking = true;
