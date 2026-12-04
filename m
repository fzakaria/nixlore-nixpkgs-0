From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python313Packages.backports-zstd: 1.8.0 -> 1.8.1
Date: Fri, 04 Dec 2026 12:34:56 +0000
Message-ID: <597482.patch.5aecfcd1875c@nixpkgs.nixlore.dev>
In-Reply-To: <597482@nixpkgs.nixlore.dev>
References: <597482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597482/commits/5aecfcd1875cd08fbbf64d1850efbf5e9c37f1a2
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rogdham/backports.zstd/compare/v1.8.0...v1.8.1

Changelog: https://github.com/rogdham/backports.zstd/blob/v1.8.1/CHANGELOG.md
(cherry picked from commit d30e44a664e28625f990b30c5860618b9ad965ac)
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
