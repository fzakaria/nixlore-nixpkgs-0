From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] python3.pkgs.beets-audible: fix build by using correct build system
Date: Sun, 08 Feb 2026 09:03:08 +0000
Message-ID: <488256.patch.056cd18f81b6@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256/commits/056cd18f81b6115e2094e4cbdfac07334443002b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fixup to 5e56730e6a4b .
---
 pkgs/development/python-modules/beets-audible/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/beets-audible/default.nix b/pkgs/development/python-modules/beets-audible/default.nix
index 5dc42ab5faae..01e15bfcdf0c 100644
--- a/pkgs/development/python-modules/beets-audible/default.nix
+++ b/pkgs/development/python-modules/beets-audible/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
 
   # build-system
-  hatchling,
+  uv-build,
 
   # native
   beets-minimal,
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    hatchling
+    uv-build
   ];
 
   nativeBuildInputs = [
