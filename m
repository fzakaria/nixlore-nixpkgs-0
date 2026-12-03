From: "Matteo Bonesoli" <snifex@phnxdev.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] harec: 0.26.0 -> 0.26.3
Date: Thu, 03 Dec 2026 08:48:57 +0000
Message-ID: <596992.patch.0c92806bea44@nixpkgs.nixlore.dev>
In-Reply-To: <596992@nixpkgs.nixlore.dev>
References: <596992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596992/commits/0c92806bea441fb09d5c376a87c8e778e4718bda
X-GitHub-Login: snifexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

()
---
 pkgs/by-name/ha/harec/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index 6b6c6290a071..3e72f2ddfab0 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "0.26.0";
+  version = "0.26.3";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
     tag = finalAttrs.version;
-    hash = "sha256-azj37C+Uw8wqy0lf3g/kB353iufY6P7Rf20aLCRp9a8=";
+    hash = "sha256-D6CtTesIQNrVhILkSUzurLM2rpsEk4/46/HLDnMw6qY=";
   };
 
   nativeBuildInputs = [ qbe ];
@@ -74,7 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://harelang.org/";
     description = "Bootstrapping Hare compiler written in C for POSIX systems";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sikmir ];
+    maintainers = with lib.maintainers; [
+      sikmir
+      snifexx
+    ];
     mainProgram = "harec";
     # The upstream developers do not like proprietary operating systems; see
     # https://harelang.org/platforms/
