From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python313Packages.backports-zstd: 1.8.0 -> 1.8.1
Date: Fri, 04 Dec 2026 11:45:25 +0000
Message-ID: <597473.patch.1dc98cdc04f8@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/1dc98cdc04f839300fedb39da718b7ae2bc1b506
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114525.321j118qNyF-JanVQ-NUIr2eg3ulMV30gu1fE1RY8zk@z>

Diff: https://github.com/rogdham/backports.zstd/compare/v1.8.0...v1.8.1

Changelog: https://github.com/rogdham/backports.zstd/blob/v1.8.1/CHANGELOG.md
(cherry picked from commit f2dd7697ad7248502df6750f2b03ab513785e713)
---
 pkgs/development/python-modules/backports-zstd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
index 3ca752600804..0e0ac05775bc 100644
--- a/pkgs/development/python-modules/backports-zstd/default.nix
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "backports-zstd";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm -r "$out/src/c/zstd"
     '';
-    hash = "sha256-Rq9ofN84GNzBZAg1tkw526k1dJHg8xPRGfnNOLmAieg=";
+    hash = "sha256-X2zpyou5jPcxyPK3OSuoc6qGt1VyGx1SLGwU/p6SDho=";
   };
 
   postPatch = ''
