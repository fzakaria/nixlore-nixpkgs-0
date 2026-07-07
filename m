From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyoxigraph: 0.5.9 -> 0.5.13
Date: Tue, 07 Jul 2026 02:49:16 +0000
Message-ID: <539130.patch.9f3d1208744f@nixpkgs.nixlore.dev>
In-Reply-To: <539130@nixpkgs.nixlore.dev>
References: <539130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539130/commits/9f3d1208744fd9b2aa24f5298a8ebc27343a3d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyoxigraph/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
index 899d5aa65965..a6db46fdff02 100644
--- a/pkgs/development/python-modules/pyoxigraph/default.nix
+++ b/pkgs/development/python-modules/pyoxigraph/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "pyoxigraph";
   pyproject = true;
-  version = "0.5.9";
+  version = "0.5.13";
 
   __structuredAttrs = true;
 
@@ -21,12 +21,12 @@ buildPythonPackage (finalAttrs: {
     repo = "oxigraph";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-I5NI1IoK+FPCmUUcLdyzBao7tuB8XIycPYQ6slYCtJc=";
+    hash = "sha256-uOmHsiBMxieJ5AqULWh7tajrtNIJZhJs9eo7ANR3VBc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-QMbhtKoVa1fN6BQwAZfPelxCV5MCqodqpN7qHJs70KE=";
+    hash = "sha256-Hvlh6TVZGXHGTaVhR6GynhAmo7O/Lk8OpYg1VrjucCU=";
   };
 
   buildAndTestSubdir = "python";
