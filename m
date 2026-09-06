From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/32] python3Packages.pyindego: 3.2.2 -> 3.2.3
Date: Sun, 06 Sep 2026 01:28:55 +0000
Message-ID: <560380.patch.df7837cb9fd3@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/df7837cb9fd3c3b561e269e51488b46448b10589
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sander1988/pyIndego/compare/3.2.2...3.2.3

Changelog: https://github.com/sander1988/pyIndego/blob/3.2.3/CHANGELOG.md
---
 pkgs/development/python-modules/pyindego/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyindego/default.nix b/pkgs/development/python-modules/pyindego/default.nix
index d3a082afc811..f1f0244e01ef 100644
--- a/pkgs/development/python-modules/pyindego/default.nix
+++ b/pkgs/development/python-modules/pyindego/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pyindego";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sander1988";
     repo = "pyIndego";
     tag = version;
-    hash = "sha256-x8/MSbn+urmArQCyxZU1JEUyATJsPzp7bflymE+1rkk=";
+    hash = "sha256-fg9fYL+xXchRHjEh6rb+rMEyUpm11rPsIuDknspzbf8=";
   };
 
   postPatch = ''
