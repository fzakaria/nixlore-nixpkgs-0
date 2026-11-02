From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.pypdf: 6.19.0 -> 6.20.1
Date: Mon, 02 Nov 2026 23:53:25 +0000
Message-ID: <582473.patch.6011cbf856e5@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473/commits/6011cbf856e52ade93f974ea97e3c22a068412d3
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.19.0...6.20.1

Changelog: https://github.com/py-pdf/pypdf/blob/6.20.1/CHANGELOG.md
(cherry picked from commit 73115402515e073f09c387ecdb7db5b4cb36b56a)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 2d480ff490c8..fed67664de3a 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.19.0";
+  version = "6.20.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-9idq59BNXL0fqQOxk2+Joj4q3khEGv5uGUpbjrokHHs=";
+    hash = "sha256-zpJlzjl6nnwR8vQmEfLKqM2l3++FfsMRCPHNClaYxEs=";
   };
 
   outputs = [
