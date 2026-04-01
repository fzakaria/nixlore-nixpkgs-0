From: "Stephen D" <webmaster@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] kikit: switch to kicad9 due to incompatibility with kicad 10
Date: Wed, 01 Apr 2026 23:35:42 +0000
Message-ID: <505852.patch.03efd6e00149@nixpkgs.nixlore.dev>
In-Reply-To: <505852@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852/commits/03efd6e00149d230a456689a440ff0c4ede9364f
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index f75fd83163e5..d78c6528ada6 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -6,7 +6,7 @@
   bats,
   buildPythonApplication,
   callPackage,
-  kicad,
+  kicad9,
   numpy,
   click,
   markdown2,
@@ -47,7 +47,7 @@ buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = [
-    kicad
+    kicad9
     numpy
     click
     markdown2
