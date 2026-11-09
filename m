From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dateparser: 1.4.3 -> 1.5.0
Date: Mon, 09 Nov 2026 19:01:29 +0000
Message-ID: <585640.patch.3883bb61cbbe@nixpkgs.nixlore.dev>
In-Reply-To: <585640@nixpkgs.nixlore.dev>
References: <585640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585640/commits/3883bb61cbbe8e3f7006c82567db874f5c047edd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scrapinghub/dateparser/compare/v1.4.3...v1.5.0

Changelog: https://github.com/scrapinghub/dateparser/blob/v1.5.0/HISTORY.rst
---
 pkgs/development/python-modules/dateparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index c55aaefe93a3..0db56d2060e1 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dateparser";
-  version = "1.4.3";
+  version = "1.5.0";
 
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scrapinghub";
     repo = "dateparser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HaT+8aJ1qJ0irbDsv0nGn5Ln58lxfIIO6MnV+iOdEPM=";
+    hash = "sha256-n9vYm7PSiyNrBz8cUN5avm5Dx2nWAJPmgJrCYxO+3p4=";
   };
 
   build-system = [ setuptools ];
