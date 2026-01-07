From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/57] python3Packages.uiprotect: 7.33.3 -> 8.0.0
Date: Wed, 07 Jan 2026 18:10:24 +0000
Message-ID: <477824.patch.87d0e7bff7b2@nixpkgs.nixlore.dev>
In-Reply-To: <477824@nixpkgs.nixlore.dev>
References: <477824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477824/commits/87d0e7bff7b22ae25464d2f2964c5a53e3664d06
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uilibs/uiprotect/compare/v7.33.3...v8.0.0

Changelog: https://github.com/uilibs/uiprotect/blob/v8.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index bcaf1d417bb7..31a87ad75008 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -11,6 +11,7 @@
   aiohttp,
   aioshutil,
   async-timeout,
+  av,
   convertertools,
   dateparser,
   orjson,
@@ -39,14 +40,14 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "7.33.3";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${version}";
-    hash = "sha256-sVWgomaCrfZSlJpoLfYLkZXgJE0dw8ki8+VTbhkoDaE=";
+    hash = "sha256-YYF7YERl9pKpnfD1Q00NlL8zWfEohMBO3UuidedLHn0=";
   };
 
   build-system = [ poetry-core ];
@@ -61,6 +62,7 @@ buildPythonPackage rec {
     aiohttp
     aioshutil
     async-timeout
+    av
     convertertools
     dateparser
     orjson
