From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] python3Packages.python-roborock: 7.1.1 -> 7.2.3
Date: Sun, 06 Sep 2026 01:28:43 +0000
Message-ID: <560380.patch.6b9203ef94c0@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/6b9203ef94c0b58db1ac289ef8e018c9275e8c22
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.1.1...v7.2.3

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.2.3/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index be93466bcaa9..89d9aceaf62c 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.1.1";
+  version = "7.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6sLF/QmleofdsKnJi2IfOmtWAyBRS3GQgIwZz/tWODs=";
+    hash = "sha256-rrtAH12oSvF3CgLBuSQ50Q32Cr/wfsGVskeSUa3v3/M=";
   };
 
   pythonRelaxDeps = [
