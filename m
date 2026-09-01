From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202608311 -> 0.1.202609011
Date: Tue, 01 Sep 2026 05:53:33 +0000
Message-ID: <558683.patch.2c13d6cd5522@nixpkgs.nixlore.dev>
In-Reply-To: <558683@nixpkgs.nixlore.dev>
References: <558683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558683/commits/2c13d6cd5522ca20363ab5fcbdd93255a3679bef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202608311...v0.1.202609011

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202609011
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index a99bea1d9a30..f056a06bb4ec 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202608311";
+  version = "0.1.202609011";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VRQ3QdQ9r0QW5j/jSsO27UJhkDXASdeqxhKRijphV4I=";
+    hash = "sha256-hUMmp0OxronPvm5aDsduiEbY3ODwuvS4VJ/JqHUCaLs=";
   };
 
   __darwinAllowLocalNetworking = true;
