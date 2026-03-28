From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: 0.4.6 -> 0.4.7
Date: Sat, 28 Mar 2026 14:16:05 +0000
Message-ID: <504375.patch.a8c0a2b219e7@nixpkgs.nixlore.dev>
In-Reply-To: <504375@nixpkgs.nixlore.dev>
References: <504375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504375/commits/a8c0a2b219e7a4025fd26edb83cb337fd05eab5f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytr-org/pytr/compare/v0.4.6...v0.4.7

Changelog: https://github.com/pytr-org/pytr/releases/tag/v0.4.7
---
 pkgs/by-name/py/pytr/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
index 4eecd6d3558d..7adb5efa55e6 100644
--- a/pkgs/by-name/py/pytr/package.nix
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pytr";
-  version = "0.4.6";
+  version = "0.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytr-org";
     repo = "pytr";
     tag = "v${version}";
-    hash = "sha256-2x0Kwg4upKLwFYslyIvXcssdO4W8l0Gs3qvy6kJYNnI=";
+    hash = "sha256-+GIjNtlg9q125jf8p5AyE1F+lT0mfqQaSJbusp0kRmo=";
   };
 
   build-system = with python3Packages; [
@@ -28,6 +28,8 @@ python3Packages.buildPythonApplication rec {
     babel
     certifi
     coloredlogs
+    cryptography
+    curl-cffi
     ecdsa
     packaging
     pathvalidate
