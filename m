From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.unicode-rbnf: 2.4.0 -> 2.5.2
Date: Thu, 03 Dec 2026 01:25:05 +0000
Message-ID: <596878.patch.e5196f77bd58@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/e5196f77bd5829b36e4dd3329f61232cf54c7b65
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rhasspy/unicode-rbnf/compare/v2.4.0...v2.5.2

Changelog: https://github.com/rhasspy/unicode-rbnf/blob/v2.5.2/CHANGELOG.md
---
 pkgs/development/python-modules/unicode-rbnf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unicode-rbnf/default.nix b/pkgs/development/python-modules/unicode-rbnf/default.nix
index 57cd808a5c63..21b0b26fd810 100644
--- a/pkgs/development/python-modules/unicode-rbnf/default.nix
+++ b/pkgs/development/python-modules/unicode-rbnf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "unicode-rbnf";
-  version = "2.4.0";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "unicode-rbnf";
     tag = "v${version}";
-    hash = "sha256-t5QHZVBIRVyhqmgVno3Nql6W0Q91DZ8sJA+nFBdKkj4=";
+    hash = "sha256-cOtsZv4AotnZLUrWMVjUjDkXiqzk5x5yyYQpqjLcbT0=";
   };
 
   build-system = [ setuptools ];
