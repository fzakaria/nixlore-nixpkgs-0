From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 6.20.1 -> 6.21.0
Date: Sat, 17 Oct 2026 04:21:27 +0000
Message-ID: <575120.patch.f0209f02b75b@nixpkgs.nixlore.dev>
In-Reply-To: <575120@nixpkgs.nixlore.dev>
References: <575120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575120/commits/f0209f02b75bad5070459d90d5627926db6f4aaf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.20.1...6.21.0

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.0/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index fed67664de3a..0c59684d70f9 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.20.1";
+  version = "6.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-zpJlzjl6nnwR8vQmEfLKqM2l3++FfsMRCPHNClaYxEs=";
+    hash = "sha256-URcrPWp0bIaD2XwijMuxXPPky8TI7drC8BMe5Gg5k6Q=";
   };
 
   outputs = [
