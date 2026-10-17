From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iamdata: 0.1.202610161 -> 0.1.202610171
Date: Sat, 17 Oct 2026 08:27:27 +0000
Message-ID: <575177.patch.ffe79fb88b65@nixpkgs.nixlore.dev>
In-Reply-To: <575177@nixpkgs.nixlore.dev>
References: <575177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575177/commits/ffe79fb88b65c254d9a968a05680658653a04aa4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610161...v0.1.202610171

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610171
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 9057a18fcacb..ab6819053a5b 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610161";
+  version = "0.1.202610171";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I7A+ncJB6EdWOzBYbNdd/bLfzdU6FWfxgJD8zDHpNDg=";
+    hash = "sha256-X/mLB9vRvAKyN8v1jndR8qflEjiSoEP+k1/JXTAD5/0=";
   };
 
   __darwinAllowLocalNetworking = true;
