From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.*: remove myself as maintainer from packages where I was
Date: Thu, 12 Feb 2026 18:53:11 +0000
Message-ID: <489880.patch.c8930b53958e@nixpkgs.nixlore.dev>
In-Reply-To: <489880@nixpkgs.nixlore.dev>
References: <489880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489880/commits/c8930b53958e0b4dfd192b3b62293d47e1289daf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never used any of these packages, and was simply the maintainer of
convenience. Dropping myself from this, someone else can pick it up if
they want to in the future.

(cherry picked from commit 3b5d52a444cd3ead32dbd6b4c40c3c9508645de9)
---
 pkgs/development/compilers/elm/packages/elm-analyse/default.nix | 2 +-
 .../compilers/elm/packages/elm-doc-preview/default.nix          | 2 +-
 .../compilers/elm/packages/elm-git-install/default.nix          | 2 +-
 pkgs/development/compilers/elm/packages/elm-graphql/default.nix | 2 +-
 .../compilers/elm/packages/elm-language-server/default.nix      | 2 +-
 pkgs/development/compilers/elm/packages/elm-live/default.nix    | 2 +-
 .../compilers/elm/packages/elm-optimize-level-2/default.nix     | 2 +-
 pkgs/development/compilers/elm/packages/elm-spa/default.nix     | 2 +-
 pkgs/development/compilers/elm/packages/elm-upgrade/default.nix | 2 +-
 .../compilers/elm/packages/elm-verify-examples/default.nix      | 2 +-
 pkgs/development/compilers/elm/packages/elm-xref/default.nix    | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-analyse/default.nix b/pkgs/development/compilers/elm/packages/elm-analyse/default.nix
index d3b1773cd28f..6f8a5376b9bc 100644
--- a/pkgs/development/compilers/elm/packages/elm-analyse/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-analyse/default.nix
@@ -52,7 +52,7 @@ buildNpmPackage (finalAttrs: {
     description = "Analyse your Elm code, identify deficiencies and apply best practices";
     homepage = "https://stil4m.github.io/elm-analyse/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-analyse";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix b/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
index db77b2ee37ab..2cfd1af69308 100644
--- a/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
@@ -40,6 +40,6 @@ buildNpmPackage (finalAttrs: {
     description = "Elm offline documentation previewer";
     homepage = "https://github.com/dmy/elm-doc-preview";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-git-install/default.nix b/pkgs/development/compilers/elm/packages/elm-git-install/default.nix
index e4147066a54b..348ee58ae3cf 100644
--- a/pkgs/development/compilers/elm/packages/elm-git-install/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-git-install/default.nix
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     description = "Install private Elm packages from any git url";
     homepage = "https://github.com/robinheghan/elm-git-install";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-git-install";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/default.nix b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
index aeae04edae50..bc42fb79eb92 100644
--- a/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
@@ -43,7 +43,7 @@ buildNpmPackage (finalAttrs: {
     description = "Autogenerate type-safe GraphQL queries in Elm";
     homepage = "https://github.com/dillonkearns/elm-graphql";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-graphql";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-language-server/default.nix b/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
index ad641a113053..933cb9e60069 100644
--- a/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-language-server/default.nix
@@ -30,6 +30,6 @@ buildNpmPackage (finalAttrs: {
     mainProgram = "elm-language-server";
     homepage = "https://github.com/elm-tooling/elm-language-server";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-live/default.nix b/pkgs/development/compilers/elm/packages/elm-live/default.nix
index 09d9f45c33df..a486796b0dc4 100644
--- a/pkgs/development/compilers/elm/packages/elm-live/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-live/default.nix
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
     description = "Flexible dev server for Elm with live-reload";
     homepage = "https://www.elm-live.com";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-live";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
index dcc5777d4127..6b5e7e860ca8 100644
--- a/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-optimize-level-2/default.nix
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     description = "A second level of optimization for the Javascript that the Elm Compiler produces.";
     homepage = "https://github.com/mdgriffith/elm-optimize-level-2";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-optimize-level-2";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-spa/default.nix b/pkgs/development/compilers/elm/packages/elm-spa/default.nix
index 6dfe348f7192..3530874f00d0 100644
--- a/pkgs/development/compilers/elm/packages/elm-spa/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-spa/default.nix
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     description = "Elm single-page-apps made easy";
     homepage = "https://www.elm-spa.dev/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-spa";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-upgrade/default.nix b/pkgs/development/compilers/elm/packages/elm-upgrade/default.nix
index 6e7e6b1f82d5..dc9f89e84b2a 100644
--- a/pkgs/development/compilers/elm/packages/elm-upgrade/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-upgrade/default.nix
@@ -33,7 +33,7 @@ buildNpmPackage (finalAttrs: {
     description = "Upgrade your Elm 0.18 projects to Elm 0.19";
     homepage = "https://github.com/avh4/elm-upgrade";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-upgrade";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
index 887eec701cc7..5a25df2e6cf7 100644
--- a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
@@ -44,7 +44,7 @@ buildNpmPackage (finalAttrs: {
     description = "Verify examples in your docs";
     homepage = "https://github.com/stoeffel/elm-verify-examples";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-verify-examples";
   };
 })
diff --git a/pkgs/development/compilers/elm/packages/elm-xref/default.nix b/pkgs/development/compilers/elm/packages/elm-xref/default.nix
index 616bbca334a2..697d9f5caaff 100644
--- a/pkgs/development/compilers/elm/packages/elm-xref/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-xref/default.nix
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
     description = "Cross referencing tool for Elm";
     homepage = "https://github.com/zwilias/elm-xref";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
     mainProgram = "elm-xref";
   };
 })
