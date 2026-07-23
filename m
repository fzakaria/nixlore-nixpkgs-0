From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_gecode:_6.3.0_=E2=86=92_6.4.0?=
Date: Thu, 23 Jul 2026 07:49:50 +0000
Message-ID: <544802.patch.9fe0f498ed93@nixpkgs.nixlore.dev>
In-Reply-To: <544802@nixpkgs.nixlore.dev>
References: <544802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544802/commits/9fe0f498ed93d62029082ecc66327b3d6987243f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c79cf74bd25be6aa6e6fb4a31dfdddd1d4564a1e)
---
 pkgs/by-name/ge/gecode/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gecode/package.nix b/pkgs/by-name/ge/gecode/package.nix
index 78fa99afcb21..d325f2501a3f 100644
--- a/pkgs/by-name/ge/gecode/package.nix
+++ b/pkgs/by-name/ge/gecode/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   bison,
+  cmake,
   flex,
   perl,
   gmp,
@@ -13,19 +14,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gecode";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "Gecode";
     repo = "gecode";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-i1geBYMO+edZJekKe/zO+kkgd/S4jSiSZnDLfSRlXwc=";
+    hash = "sha256-WhMN7QC+VQfvHUV1LLaW7I7fG++/fznh1ZDUY/Q8zD8=";
   };
 
   enableParallelBuilding = true;
   dontWrapQtApps = true;
   nativeBuildInputs = [
     bison
+    cmake
     flex
   ];
   buildInputs = [
