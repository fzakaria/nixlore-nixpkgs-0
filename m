From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] python3Packages.aiohomematic-config: 2026.8.0 -> 2026.8.1
Date: Sun, 06 Sep 2026 01:29:05 +0000
Message-ID: <560380.patch.a05f66647e26@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/a05f66647e269e39a793aaf04c441025abd0f1fd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sukramj/aiohomematic-config/compare/2026.8.0...2026.8.1

Changelog: https://github.com/sukramj/aiohomematic-config/blob/2026.8.1/changelog.md
---
 .../python-modules/aiohomematic-config/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic-config/default.nix b/pkgs/development/python-modules/aiohomematic-config/default.nix
index 687406c07ca1..52d2be67fd4f 100644
--- a/pkgs/development/python-modules/aiohomematic-config/default.nix
+++ b/pkgs/development/python-modules/aiohomematic-config/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic-config";
-  version = "2026.8.0";
+  version = "2026.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sukramj";
     repo = "aiohomematic-config";
     tag = finalAttrs.version;
-    hash = "sha256-R5CtNWLzmYPoJZ2d6Uzl1/EERtZSaXmKFUh1lMoVyDs=";
+    hash = "sha256-Rype4Ojs74mvKwN1e/E+NuUxFknS8HTlyIxcW82x3KY=";
   };
 
   build-system = [ setuptools ];
