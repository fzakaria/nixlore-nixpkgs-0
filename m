From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.iamdata: 0.1.202601101 -> 0.1.202601111
Date: Sat, 10 Jan 2026 20:15:54 +0000
Message-ID: <478797.patch.84a0f3503a86@nixpkgs.nixlore.dev>
In-Reply-To: <478797@nixpkgs.nixlore.dev>
References: <478797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478797/commits/84a0f3503a86ee3078f5b91828d136a801c93694
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202601101...v0.1.202601111

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202601111
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 77ee02f84dc1..6f0340b5d808 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202601101";
+  version = "0.1.202601111";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3GDzteOAP3t/mkgEpuQ6Yyt1m8QdNPEoNkoVPpjYaio=";
+    hash = "sha256-OWyuLeeXEWGkXbP+nSNZ4VmbCtDOjazIpe4q5fhaCdc=";
   };
 
   __darwinAllowLocalNetworking = true;
