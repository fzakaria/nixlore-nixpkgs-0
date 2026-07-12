From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.openccu-loom-types: 0.1.52 -> 0.1.53
Date: Sun, 12 Jul 2026 18:37:45 +0000
Message-ID: <541139.patch.8a8a6b490a77@nixpkgs.nixlore.dev>
In-Reply-To: <541139@nixpkgs.nixlore.dev>
References: <541139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541139/commits/8a8a6b490a77514527a80845b63d64a7c80e3ab4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-types/compare/v0.1.52...v0.1.53

Changelog: https://github.com/SukramJ/openccu-loom-types/blob/v0.1.53/changelog.md
---
 .../development/python-modules/openccu-loom-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
index c61cccc380f5..be68cd180293 100644
--- a/pkgs/development/python-modules/openccu-loom-types/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-types/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-types";
-  version = "0.1.52";
+  version = "0.1.53";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-types";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cdQvGvOc8RZJ5riWHeRkY07RWu6z9kDYCVSC3+tWPPA=";
+    hash = "sha256-WoNB/xYE24qfmCSflWqgPp9FVDdCTAdOylOiOL5byMI=";
   };
 
   build-system = [ setuptools ];
