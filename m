From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tzlocal: 5.4.4 -> 5.4.5
Date: Thu, 22 Oct 2026 20:14:45 +0000
Message-ID: <577521.patch.ce2d1ec14c55@nixpkgs.nixlore.dev>
In-Reply-To: <577521@nixpkgs.nixlore.dev>
References: <577521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577521/commits/ce2d1ec14c55d4a52b9b412901be0e6ac2289a91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/regebro/tzlocal/compare/5.4.4...5.4.5

Changelog: https://github.com/regebro/tzlocal/blob/5.4.5/CHANGES.txt
---
 pkgs/development/python-modules/tzlocal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tzlocal/default.nix b/pkgs/development/python-modules/tzlocal/default.nix
index fdd7bd269bce..92da1f28ec5b 100644
--- a/pkgs/development/python-modules/tzlocal/default.nix
+++ b/pkgs/development/python-modules/tzlocal/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tzlocal";
-  version = "5.4.4"; # version needs to be compatible with APScheduler
+  version = "5.4.5"; # version needs to be compatible with APScheduler
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "regebro";
     repo = "tzlocal";
     tag = finalAttrs.version;
-    hash = "sha256-kZ3+YpmJJ7ZHKbEp5RELVnGtwAOJph19Wf32lwuokNM=";
+    hash = "sha256-I84hCUYd5mmZpoawsPPWfTKVyg1Vn7QxmUD1Gk41eiw=";
   };
 
   build-system = [ setuptools ];
