From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prowlpy: 1.1.3 -> 1.1.4
Date: Fri, 01 May 2026 16:01:32 +0000
Message-ID: <515521.patch.93ecadff8435@nixpkgs.nixlore.dev>
In-Reply-To: <515521@nixpkgs.nixlore.dev>
References: <515521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515521/commits/93ecadff8435cab66f00579c1c63ed9181623864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OMEGARAZER/prowlpy/compare/v1.1.3...v1.1.4

Changelog: https://github.com/OMEGARAZER/prowlpy/releases/tag/v1.1.4
---
 pkgs/development/python-modules/prowlpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prowlpy/default.nix b/pkgs/development/python-modules/prowlpy/default.nix
index b08a4663bed0..3e9e378de2af 100644
--- a/pkgs/development/python-modules/prowlpy/default.nix
+++ b/pkgs/development/python-modules/prowlpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "prowlpy";
-  version = "1.1.3";
+  version = "1.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OMEGARAZER";
     repo = "prowlpy";
     tag = "v${version}";
-    hash = "sha256-AotlO1CTe1jv9nu9drQWXYi445Pl5c+89/ep3i+vWwA=";
+    hash = "sha256-vtLj0Rxl8XM6JigM5kWQWiEaE8dDQ40zsZGRPfJ+aiY=";
   };
 
   build-system = [ setuptools ];
