From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 6.21.0 -> 6.21.1
Date: Sat, 17 Oct 2026 23:08:35 +0000
Message-ID: <575430.patch.e5f9f6ff8e60@nixpkgs.nixlore.dev>
In-Reply-To: <575430@nixpkgs.nixlore.dev>
References: <575430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575430/commits/e5f9f6ff8e600593d82ff05dda1318ff17eb7716
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.0...6.21.1

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.1/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 0c59684d70f9..473f362e09c3 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.0";
+  version = "6.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-URcrPWp0bIaD2XwijMuxXPPky8TI7drC8BMe5Gg5k6Q=";
+    hash = "sha256-NMt59slIF74Ml+j1TTXAXMQ3RNsAGb2HSK6mZNadTew=";
   };
 
   outputs = [
