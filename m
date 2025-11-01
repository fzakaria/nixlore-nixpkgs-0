From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psnawp: 3.0.0 -> 3.0.1
Date: Sat, 01 Nov 2025 18:12:12 +0000
Message-ID: <457600.patch.574172eed980@nixpkgs.nixlore.dev>
In-Reply-To: <457600@nixpkgs.nixlore.dev>
References: <457600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457600/commits/574172eed98091ec53a398341ecbed8b9f72e281
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/YoshikageKira/psnawp/compare/v3.0.0...v3.0.1

Changelog: https://codeberg.org/YoshikageKira/psnawp/releases/tag/v3.0.1
---
 pkgs/development/python-modules/psnawp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psnawp/default.nix b/pkgs/development/python-modules/psnawp/default.nix
index a152dc689f47..d40c39ee4cc2 100644
--- a/pkgs/development/python-modules/psnawp/default.nix
+++ b/pkgs/development/python-modules/psnawp/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "psnawp";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "YoshikageKira";
     repo = "psnawp";
     tag = "v${version}";
-    hash = "sha256-JS8VGwIsCr21rwjXCRUXsoVHfFyLTZtgp+ZJcXWCCsQ=";
+    hash = "sha256-qENKZC5U4jedl2RvmIGk52r0Vd/oMLEcp6DERYLctAs=";
   };
 
   build-system = [ poetry-core ];
