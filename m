From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymc: 6.3.2 -> 6.4.0
Date: Fri, 30 Oct 2026 10:09:47 +0000
Message-ID: <580906.patch.ce209efa3e35@nixpkgs.nixlore.dev>
In-Reply-To: <580906@nixpkgs.nixlore.dev>
References: <580906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580906/commits/ce209efa3e3546e1f799c988421ac02dc01b5b9f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pymc/compare/v6.3.2...v6.4.0

Changelog: https://github.com/pymc-devs/pymc/releases/tag/v6.4.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/pymc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymc/default.nix b/pkgs/development/python-modules/pymc/default.nix
index ca3806c81ea2..0b21014c2f33 100644
--- a/pkgs/development/python-modules/pymc/default.nix
+++ b/pkgs/development/python-modules/pymc/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   arviz,
+  better-optimize,
   cachetools,
   cloudpickle,
   matplotlib,
@@ -23,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymc";
-  version = "6.3.2";
+  version = "6.4.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pymc-devs";
     repo = "pymc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0s0Yzp+f/Yij9LOzH2ZUoqoCiMFzm9cd8v0CfZc6uco=";
+    hash = "sha256-81/9vKHsuK9MF2MquMxZZsHO7GKCIQpJwrPYyGz6ar0=";
   };
 
   build-system = [
@@ -44,6 +45,7 @@ buildPythonPackage (finalAttrs: {
   ];
   dependencies = [
     arviz
+    better-optimize
     cachetools
     cloudpickle
     # `matplotlib` is an undeclared runtime dependency: the default (`progressbar = True`) sampling
