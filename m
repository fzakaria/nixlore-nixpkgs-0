From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lerc: 4.2.0 -> 4.3.0
Date: Sun, 01 Nov 2026 23:37:06 +0000
Message-ID: <582003.patch.c8db46b8bbe7@nixpkgs.nixlore.dev>
In-Reply-To: <582003@nixpkgs.nixlore.dev>
References: <582003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582003/commits/c8db46b8bbe71ee3fef5b41d64b6961e61106d9b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esri/lerc/compare/v4.2.0...v4.3.0

Changelog: https://github.com/Esri/lerc/blob/v4.3.0/CHANGELOG.md
---
 pkgs/by-name/le/lerc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lerc/package.nix b/pkgs/by-name/le/lerc/package.nix
index bb308c0ea2b8..7925241cf31a 100644
--- a/pkgs/by-name/le/lerc/package.nix
+++ b/pkgs/by-name/le/lerc/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lerc";
-  version = "4.2.0";
+  version = "4.3.0";
 
   outputs = [
     "out"
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "esri";
     repo = "lerc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ysD+0B5yMOdNOKe9MS2T8o0KgqygdxLYiLMr8XeG4JE=";
+    hash = "sha256-ClrsgFGJCYDQD3Aorjqa+THiN+UPzrR+SomOqButX8Q=";
   };
 
   # Required to get the freebsd-ports patch to apply.
