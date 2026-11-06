From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: 0.15.4 -> 0.15.5
Date: Fri, 06 Nov 2026 14:11:47 +0000
Message-ID: <584029.patch.cfab713d348d@nixpkgs.nixlore.dev>
In-Reply-To: <584029@nixpkgs.nixlore.dev>
References: <584029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584029/commits/cfab713d348d3ea76124a0cde6c91b91d64a92c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.4...v0.15.5

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.15.5
---
 pkgs/development/python-modules/tensordict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index a0ad858596fd..31359029b4df 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.4";
+  version = "0.15.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHiYyuI8A99yQJ43VdyOHSc00spFiXKYBuW1cX52VPM=";
+    hash = "sha256-1cCgBv7czF1nQgqdOsK173Q6uR79L0KtUpablOslGEg=";
   };
 
   build-system = [
