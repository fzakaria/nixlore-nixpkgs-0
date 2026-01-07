From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_ocamlPackages.ppxlib:_0.33.0_=E2=86=92_0.34.0?=
Date: Wed, 07 Jan 2026 06:00:42 +0000
Message-ID: <477642.patch.0822fae62129@nixpkgs.nixlore.dev>
In-Reply-To: <477642@nixpkgs.nixlore.dev>
References: <477642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477642/commits/0822fae62129767a79f238b293e06dce5e0e735c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flow/package.nix                  | 2 +-
 pkgs/development/ocaml-modules/ppxlib/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flow/package.nix b/pkgs/by-name/fl/flow/package.nix
index 2ba10797e23c..281a2fb80862 100644
--- a/pkgs/by-name/fl/flow/package.nix
+++ b/pkgs/by-name/fl/flow/package.nix
@@ -10,7 +10,7 @@
 let
   ocamlPackages = ocaml-ng.ocamlPackages.overrideScope (
     self: super: {
-      ppxlib = super.ppxlib.override { version = "0.33.0"; };
+      ppxlib = super.ppxlib.override { version = "0.34.0"; };
     }
   );
 in
diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
index 76aabf9f8194..0d5d2dfb7c15 100644
--- a/pkgs/development/ocaml-modules/ppxlib/default.nix
+++ b/pkgs/development/ocaml-modules/ppxlib/default.nix
@@ -11,7 +11,7 @@
           if lib.versionAtLeast ocaml.version "5.03" then
             if lib.versionAtLeast ocaml.version "5.04" then "0.37.0" else "0.36.2"
           else
-            "0.33.0"
+            "0.34.0"
         else
           "0.24.0"
       else
@@ -91,6 +91,9 @@ let
         sha256 = "sha256-/6RO9VHyO3XiHb1pijAxBDE4Gq8UC5/kuBwucKLSxjo=";
         min_version = "4.07";
       };
+      "0.34.0" = {
+        sha256 = "sha256-132XFloVjXrla3wDh80E6ZJ9fn55fKEDn/tbsXpmYac=";
+      };
       "0.36.2" = {
         sha256 = "sha256-yHVgB9jKwTeahGEUYQDB1hHH327MGpoKqb3ewNbk5xs=";
         min_version = "4.08";
