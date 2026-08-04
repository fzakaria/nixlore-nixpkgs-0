From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adscan: 10.1.0 -> 11.0.0
Date: Tue, 04 Aug 2026 22:37:16 +0000
Message-ID: <549321.patch.d14937d833a2@nixpkgs.nixlore.dev>
In-Reply-To: <549321@nixpkgs.nixlore.dev>
References: <549321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549321/commits/d14937d833a23de976a0181d72d20cb4e8db54bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ADScanPro/adscan/compare/v10.1.0...v11.0.0

Changelog: https://github.com/ADScanPro/adscan/blob/refs/tags/v11.0.0/CHANGELOG.md
---
 pkgs/by-name/ad/adscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adscan/package.nix b/pkgs/by-name/ad/adscan/package.nix
index a62fe9855b1b..a15ee762d12e 100644
--- a/pkgs/by-name/ad/adscan/package.nix
+++ b/pkgs/by-name/ad/adscan/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "adscan";
-  version = "10.1.0";
+  version = "11.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ADScanPro";
     repo = "adscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ITOfDt4T927fYdIiVzkowb4JWU4VTpsApdCpwWLLkK0=";
+    hash = "sha256-CuBbppx3lTj1mCJiXO3559AJPuPUesSSdfvymm9EGW0=";
   };
 
   pythonRelaxDeps = [ "credsweeper" ];
