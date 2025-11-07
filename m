From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymobiledevice3: 5.0.3 -> 5.1.2
Date: Fri, 07 Nov 2025 21:56:02 +0000
Message-ID: <459584.patch.12a6dd2f3094@nixpkgs.nixlore.dev>
In-Reply-To: <459584@nixpkgs.nixlore.dev>
References: <459584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459584/commits/12a6dd2f30944a0bfc73f9f33857d70ea8f76ab3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/doronz88/pymobiledevice3/compare/v5.0.3...v5.1.2

Changelog: https://github.com/doronz88/pymobiledevice3/releases/tag/v5.0.4
           https://github.com/doronz88/pymobiledevice3/releases/tag/v5.1.0
           https://github.com/doronz88/pymobiledevice3/releases/tag/v5.1.1
           https://github.com/doronz88/pymobiledevice3/releases/tag/v5.1.2
---
 pkgs/development/python-modules/pymobiledevice3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymobiledevice3/default.nix b/pkgs/development/python-modules/pymobiledevice3/default.nix
index 5812bdbff51c..582f2da789b0 100644
--- a/pkgs/development/python-modules/pymobiledevice3/default.nix
+++ b/pkgs/development/python-modules/pymobiledevice3/default.nix
@@ -47,14 +47,14 @@
 
 buildPythonPackage rec {
   pname = "pymobiledevice3";
-  version = "5.0.3";
+  version = "5.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doronz88";
     repo = "pymobiledevice3";
     tag = "v${version}";
-    hash = "sha256-fw7KGijIgIXXFbtNpq1QBrxUP4F6ivLQXQn94YZnQL4=";
+    hash = "sha256-HKkLkkPCu9d7iBy7FEPWR6cnNuYFgxSGN6beMCCiuyo=";
   };
 
   build-system = [
