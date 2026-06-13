From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] python3Packages.distributed: 2026.3.0 -> 2026.7.0
Date: Sat, 13 Jun 2026 22:24:02 +0000
Message-ID: <531490.patch.52560d90999a@nixpkgs.nixlore.dev>
In-Reply-To: <531490@nixpkgs.nixlore.dev>
References: <531490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531490/commits/52560d90999af65b12c8b0b5fedf7bc9608c8c71
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/distributed/compare/2026.3.0...2026.7.0

Changelog: https://github.com/dask/distributed/releases/tag/2026.7.0
---
 pkgs/development/python-modules/distributed/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/distributed/default.nix b/pkgs/development/python-modules/distributed/default.nix
index 8a03aa1cd8ea..c22fdcc53516 100644
--- a/pkgs/development/python-modules/distributed/default.nix
+++ b/pkgs/development/python-modules/distributed/default.nix
@@ -21,20 +21,20 @@
   tblib,
   toolz,
   tornado,
-  urllib3,
   zict,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "distributed";
-  version = "2026.3.0";
+  version = "2026.7.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "distributed";
     tag = finalAttrs.version;
-    hash = "sha256-lStJwJbhuyPuJ7Nbcm6S6f7tq1T5DtAy8zE1p2Mdrt0=";
+    hash = "sha256-JwN+Ey+Ii8mELa6oVS+SDiOPYyMcKdaiSjjMqDze+kc=";
   };
 
   build-system = [
@@ -58,7 +58,6 @@ buildPythonPackage (finalAttrs: {
     tblib
     toolz
     tornado
-    urllib3
     zict
   ];
 
