From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dateparser: 1.5.0 -> 1.5.1
Date: Thu, 19 Nov 2026 06:33:05 +0000
Message-ID: <590242.patch.41a92f0ab05a@nixpkgs.nixlore.dev>
In-Reply-To: <590242@nixpkgs.nixlore.dev>
References: <590242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590242/commits/41a92f0ab05afc05eb7a1314bb3096b36c338091
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scrapinghub/dateparser/compare/v1.5.0...v1.5.1

Changelog: https://github.com/scrapinghub/dateparser/blob/v1.5.1/HISTORY.rst
---
 pkgs/development/python-modules/dateparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 0db56d2060e1..6322c17ee1d0 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dateparser";
-  version = "1.5.0";
+  version = "1.5.1";
 
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scrapinghub";
     repo = "dateparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n9vYm7PSiyNrBz8cUN5avm5Dx2nWAJPmgJrCYxO+3p4=";
+    hash = "sha256-X4EeCcarbzmX5POWTIDUkmVsBQW4JBrZeJVrwWShc1Y=";
   };
 
   build-system = [ setuptools ];
