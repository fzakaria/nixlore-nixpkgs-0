From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 7.1.1 -> 7.2.0
Date: Fri, 27 Nov 2026 04:52:24 +0000
Message-ID: <593968.patch.5e5a92426288@nixpkgs.nixlore.dev>
In-Reply-To: <593968@nixpkgs.nixlore.dev>
References: <593968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593968/commits/5e5a924262882814615b0b97f8dddfa281215ffe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/7.1.1...7.2.0

Changelog: https://github.com/py-pdf/pypdf/blob/7.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 4a8510843ad5..fa51b877f01a 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "7.1.1";
+  version = "7.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-if4DKN0yKEfZuH+chz12AiMgrpzsqGMG9EgzUUBViY0=";
+    hash = "sha256-chgdoLSpE2m7HXaX9Z3wkvZd639vgK7QA4PEQBnkyhM=";
   };
 
   outputs = [
