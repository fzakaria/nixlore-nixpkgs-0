From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.iamdata: 0.1.202601091 -> 0.1.202601101
Date: Sat, 10 Jan 2026 20:15:53 +0000
Message-ID: <478797.patch.cc2af6d22eef@nixpkgs.nixlore.dev>
In-Reply-To: <478797@nixpkgs.nixlore.dev>
References: <478797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478797/commits/cc2af6d22eef212187e0f7e49460d4e879c3d9c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202601091...v0.1.202601101

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202601101
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 74e46397270b..77ee02f84dc1 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202601091";
+  version = "0.1.202601101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LcaoTSP53u13zchMRIzMNJBzqd3YZjSt+U06bhd/Ui4=";
+    hash = "sha256-3GDzteOAP3t/mkgEpuQ6Yyt1m8QdNPEoNkoVPpjYaio=";
   };
 
   __darwinAllowLocalNetworking = true;
