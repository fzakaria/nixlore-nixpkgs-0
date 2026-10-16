From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.iamdata: 0.1.202610151 -> 0.1.202610161
Date: Fri, 16 Oct 2026 07:13:11 +0000
Message-ID: <574738.patch.1c2caa45cecb@nixpkgs.nixlore.dev>
In-Reply-To: <574738@nixpkgs.nixlore.dev>
References: <574738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574738/commits/1c2caa45cecb578a4ae633ebae6e214f7ecc08df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-copilot/iam-data-python/compare/v0.1.202610151...v0.1.202610161

Changelog: https://github.com/cloud-copilot/iam-data-python/releases/tag/v0.1.202610161
---
 pkgs/development/python-modules/iamdata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iamdata/default.nix b/pkgs/development/python-modules/iamdata/default.nix
index 3f57eb49b8aa..9057a18fcacb 100644
--- a/pkgs/development/python-modules/iamdata/default.nix
+++ b/pkgs/development/python-modules/iamdata/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "iamdata";
-  version = "0.1.202610151";
+  version = "0.1.202610161";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cloud-copilot";
     repo = "iam-data-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O0Ij8FB+aDWLlyv3VuCzNk97LWc0IOfn5BZeY8ss5IE=";
+    hash = "sha256-I7A+ncJB6EdWOzBYbNdd/bLfzdU6FWfxgJD8zDHpNDg=";
   };
 
   __darwinAllowLocalNetworking = true;
