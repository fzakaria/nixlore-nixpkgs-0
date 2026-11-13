From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.9.0 -> 3.9.1
Date: Fri, 13 Nov 2026 23:20:49 +0000
Message-ID: <587888.patch.a584611fe0cc@nixpkgs.nixlore.dev>
In-Reply-To: <587888@nixpkgs.nixlore.dev>
References: <587888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587888/commits/a584611fe0ccf7e325b1dff7231fd3f86865a7f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.9.0...v3.9.1

Changelog: https://github.com/Kozea/Radicale/releases/tag/v3.9.1
---
 pkgs/by-name/ra/radicale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index 9479b088d394..03a83bc13eb0 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BXGKobapd/sxiCO+3t6mqKe/eucGj5/tXfVnaKF6bFc=";
+    hash = "sha256-L47fNYeMwTj39baHE+eM6vQp5DFHU00eGsJ+L8qhaDU=";
   };
 
   build-system = with python3.pkgs; [
