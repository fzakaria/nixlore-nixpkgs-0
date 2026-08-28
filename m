From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.openccu-loom-client: 2026.8.9 -> 2026.8.26
Date: Fri, 28 Aug 2026 05:20:10 +0000
Message-ID: <557252.patch.819f86a835c7@nixpkgs.nixlore.dev>
In-Reply-To: <557252@nixpkgs.nixlore.dev>
References: <557252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557252/commits/819f86a835c783b3c78a93e586262cabe493570f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.8.9...2026.8.26

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.8.26/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index bf0fbc88ebb1..3dc3688e97ea 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.8.9";
+  version = "2026.8.26";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-wV9CVMBmztDHmg7kxYwELW+yDiJLBElvgnAvMGaGjoY=";
+    hash = "sha256-DjJqT13U2q7ubCWAWLd4Jcw/YShPcoIfVlK5KtbVtOg=";
   };
 
   build-system = [ setuptools ];
