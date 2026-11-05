From: "Benedikt Peetz" <benedikt.peetz@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: drop maintainer `bpeetz` from some packages
Date: Thu, 05 Nov 2026 23:33:01 +0000
Message-ID: <583818.patch.c246ae2e0139@nixpkgs.nixlore.dev>
In-Reply-To: <583818@nixpkgs.nixlore.dev>
References: <583818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583818/commits/c246ae2e0139df8ddfe80824079c4d4793b252eb
X-GitHub-Login: bpeetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use them anymore, and don't have the capacity to maintain them.
---
 nixos/tests/redlib.nix                                   | 1 -
 pkgs/by-name/re/redlib/package.nix                       | 1 -
 pkgs/development/python-modules/manim-slides/default.nix | 2 +-
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
index 9d7e7ec1632a..34fb6bedbe04 100644
--- a/nixos/tests/redlib.nix
+++ b/nixos/tests/redlib.nix
@@ -6,7 +6,6 @@ in
 {
   name = "redlib";
   meta.maintainers = with lib.maintainers; [
-    bpeetz
     Guanran928
   ];
 
diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 0520efa884e9..1f6060341535 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -75,7 +75,6 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.agpl3Only;
     mainProgram = "redlib";
     maintainers = with lib.maintainers; [
-      bpeetz
       Guanran928
     ];
   };
diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index 69c78276b06a..aa7e0a9587d6 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -112,6 +112,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/jeertmans/manim-slides";
     license = lib.licenses.mit;
     mainProgram = "manim-slides";
-    maintainers = [ lib.maintainers.bpeetz ];
+    maintainers = [ ];
   };
 }
