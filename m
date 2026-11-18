From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.telnetlib3: 5.0.2 -> 5.0.3
Date: Wed, 18 Nov 2026 18:19:34 +0000
Message-ID: <590019.patch.d4114a5e6595@nixpkgs.nixlore.dev>
In-Reply-To: <590019@nixpkgs.nixlore.dev>
References: <590019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590019/commits/d4114a5e659534ac8123f060453878df58acb605
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jquast/telnetlib3/compare/5.0.2...5.0.3

Changelog: https://github.com/jquast/telnetlib3/blob/5.0.3/docs/history.rst
---
 pkgs/development/python-modules/telnetlib3/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/telnetlib3/default.nix b/pkgs/development/python-modules/telnetlib3/default.nix
index ac7fa5538245..15b83f557619 100644
--- a/pkgs/development/python-modules/telnetlib3/default.nix
+++ b/pkgs/development/python-modules/telnetlib3/default.nix
@@ -1,6 +1,5 @@
 {
   addBinToPathHook,
-  blessed,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -18,24 +17,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "telnetlib3";
-  version = "5.0.2";
+  version = "5.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jquast";
     repo = "telnetlib3";
     tag = finalAttrs.version;
-    hash = "sha256-jxpQcTm+lkMEs4D76/Rf5r6tFnTACHdI61GGTR70kZk=";
+    hash = "sha256-ev4drBlRfHEwpScEO7XcOPm7+Qc2eKT4tGn220wqxe4=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "wcwidth"
-  ];
-
   dependencies = [
-    blessed
     wcwidth
   ];
 
