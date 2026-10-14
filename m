From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.imap-tools: 1.15.1 -> 1.16.0
Date: Wed, 14 Oct 2026 19:53:15 +0000
Message-ID: <574122.patch.a67de5a66c2f@nixpkgs.nixlore.dev>
In-Reply-To: <574122@nixpkgs.nixlore.dev>
References: <574122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574122/commits/a67de5a66c2fc8f98da31f122b1a2a2dda5b2391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ikvk/imap_tools/compare/v1.15.1...v1.16.0

Changelog: https://github.com/ikvk/imap_tools/blob/v1.16.0/docs/release_notes.rst
---
 pkgs/development/python-modules/imap-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index a832f1ffd898..18b9d80a6909 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imap-tools";
-  version = "1.15.1";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ikvk";
     repo = "imap_tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4TAO3sxsTtvF/JYpltMjM4LHGlbUZfU8P/x4LSExwFY=";
+    hash = "sha256-YYGL39bPYFST7NRtYml9Ui5Mym4rK/v1WRrHeNzf4Jc=";
   };
 
   build-system = [ setuptools ];
