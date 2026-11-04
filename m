From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: 6.21.00 -> 6.21.01
Date: Wed, 04 Nov 2026 05:08:59 +0000
Message-ID: <582995.patch.9d53190ae1dc@nixpkgs.nixlore.dev>
In-Reply-To: <582995@nixpkgs.nixlore.dev>
References: <582995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582995/commits/9d53190ae1dcda54e18b673ae26b9e572dea2b44
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/v6.21.00...v6.21.01

Changelog: https://github.com/getmail6/getmail6/blob/v6.21.01/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
index d4c204fa897f..0c4ed99d6122 100644
--- a/pkgs/by-name/ge/getmail6/package.nix
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -8,14 +8,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "getmail6";
-  version = "6.21.00";
+  version = "6.21.01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getmail6";
     repo = "getmail6";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W+DJ9gh68sZbmrDjFn1iHhcBrsW/MVQOiHRe4OCwYSY=";
+    hash = "sha256-2OAhFVRC3FA6yMRYyxw3/jmjJQGcn/9UE/xNDoGtJmU=";
   };
 
   build-system = with python3.pkgs; [
@@ -45,6 +45,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   disabledTests = [
     # incompatible with sandbox
     "test_full_imap"
+    "test_idle_expunge_abort_imap"
     "test_imap_ssl_parameters"
   ];
 
