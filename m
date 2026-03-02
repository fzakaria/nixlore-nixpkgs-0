From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dsmr-parser: 1.4.4 -> 1.5
Date: Mon, 02 Mar 2026 19:07:17 +0000
Message-ID: <495915.patch.129a820194f7@nixpkgs.nixlore.dev>
In-Reply-To: <495915@nixpkgs.nixlore.dev>
References: <495915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495915/commits/129a820194f7173a0ffc00d4fe6b39aacc707b87
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ndokter/dsmr_parser/compare/v1.4.4...v.1.5

Changelog: https://github.com/ndokter/dsmr_parser/releases/tag/v.1.5
---
 pkgs/development/python-modules/dsmr-parser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dsmr-parser/default.nix b/pkgs/development/python-modules/dsmr-parser/default.nix
index c7575f56d419..d9d95005fc8e 100644
--- a/pkgs/development/python-modules/dsmr-parser/default.nix
+++ b/pkgs/development/python-modules/dsmr-parser/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dsmr-parser";
-  version = "1.4.4";
+  version = "1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndokter";
     repo = "dsmr_parser";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-/N8w4X/XsJ0tfWLKnSa5oo24mT1tftaKxAocBoA8FWk=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-+dv9V06o1kI6pX/Bq05JmUUvW+KoqauLaWqY6xhs6PE=";
   };
 
   pythonRelaxDeps = [ "dlms_cosem" ];
