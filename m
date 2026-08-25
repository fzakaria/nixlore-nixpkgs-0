From: "Clover Ison" <clover@isons.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename pyrotelekinetic to tr3foil
Date: Tue, 25 Aug 2026 18:31:03 +0000
Message-ID: <556482.patch.564ae713dcc3@nixpkgs.nixlore.dev>
In-Reply-To: <556482@nixpkgs.nixlore.dev>
References: <556482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556482/commits/564ae713dcc35dee7d78bd4019cf06e278e08e71
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reflect my github username change by updating any references to
`lib.maintainers.pyrotelekinetic` tree-wide (there's only one).
---
 maintainers/maintainer-list.nix      | 12 ++++++------
 pkgs/by-name/mi/minefair/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28211810b4aa..f4923a3f794e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23432,12 +23432,6 @@
     github = "pyle";
     githubId = 7279609;
   };
-  pyrotelekinetic = {
-    name = "Clover Ison";
-    email = "clover@isons.org";
-    github = "pyrotelekinetic";
-    githubId = 29682759;
-  };
   pyrox0 = {
     name = "Pyrox";
     email = "pyrox@pyrox.dev";
@@ -29386,6 +29380,12 @@
     github = "tpwrules";
     githubId = 208010;
   };
+  tr3foil = {
+    name = "Clover Ison";
+    email = "clover@isons.org";
+    github = "tr3foil";
+    githubId = 29682759;
+  };
   transcaffeine = {
     name = "transcaffeine";
     email = "transcaffeine@finally.coffee";
diff --git a/pkgs/by-name/mi/minefair/package.nix b/pkgs/by-name/mi/minefair/package.nix
index 2fc84795abb9..f7572e1331b1 100644
--- a/pkgs/by-name/mi/minefair/package.nix
+++ b/pkgs/by-name/mi/minefair/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Fair and infinite implementation of Minesweeper";
     homepage = "https://github.com/LyricLy/minefair";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.pyrotelekinetic ];
+    maintainers = [ lib.maintainers.tr3foil ];
     mainProgram = "minefair";
   };
 })
