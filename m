From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docify: 1.1.0 -> 1.2.1
Date: Mon, 16 Feb 2026 02:28:31 +0000
Message-ID: <490912.patch.cff6f4d5f474@nixpkgs.nixlore.dev>
In-Reply-To: <490912@nixpkgs.nixlore.dev>
References: <490912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490912/commits/cff6f4d5f47429c3a4c899ec8d82294b5d63c243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/atoerien/docify/compare/v1.1.0...v1.2.1

Changelog: https://github.com/atoerien/docify/releases/tag/v1.2.0
           https://github.com/atoerien/docify/releases/tag/v1.2.1
---
 pkgs/by-name/do/docify/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/do/docify/package.nix b/pkgs/by-name/do/docify/package.nix
index 2325f452afc0..37a77f1fb798 100644
--- a/pkgs/by-name/do/docify/package.nix
+++ b/pkgs/by-name/do/docify/package.nix
@@ -6,18 +6,18 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "docify";
-  version = "1.1.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "AThePeanut4";
+    owner = "atoerien";
     repo = "docify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pENahqprTf6weP6qi9CyeQPdNOqr9c/q7j6GO9Lq3N4=";
+    hash = "sha256-xp8VsDv2Wf8g2mUMPmBgWoyWpJna/r1xPgqO3SUqcR0=";
   };
 
   build-system = with python3Packages; [
-    pdm-backend
+    hatchling
   ];
 
   dependencies = with python3Packages; [
@@ -31,9 +31,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/AThePeanut4/docify/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/atoerien/docify/releases/tag/v${finalAttrs.version}";
     description = "Script to add docstrings to Python type stubs using reflection";
-    homepage = "https://github.com/AThePeanut4/docify";
+    homepage = "https://github.com/atoerien/docify";
     license = lib.licenses.mit;
     mainProgram = "docify";
     maintainers = with lib.maintainers; [ dotlambda ];
