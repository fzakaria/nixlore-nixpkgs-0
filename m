From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wivrn: 26.9 -> 26.11
Date: Sun, 29 Nov 2026 21:38:06 +0000
Message-ID: <595238.patch.84c76ca9e9e6@nixpkgs.nixlore.dev>
In-Reply-To: <595238@nixpkgs.nixlore.dev>
References: <595238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595238/commits/84c76ca9e9e6072abdb1d0daa2cd9a32ae9208b7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1a6468f9d9432c1a23e5098a43f2af465c64e33b)
---
 pkgs/by-name/wi/wivrn/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 86e5ea73915e..c61b799d0d2b 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -55,13 +55,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "26.9";
+  version = "26.11";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/kXgbku/4EeYY5YTwtY71csgxOP8bRACLqOvKXolg5g=";
+    hash = "sha256-eJZPjkQE+8+4pgpxsih61uTZ0IhVb+BGtPw8deR2C/I=";
   };
 
   monado = applyPatches {
@@ -69,8 +69,8 @@ stdenv.mkDerivation (finalAttrs: {
       domain = "gitlab.freedesktop.org";
       owner = "monado";
       repo = "monado";
-      rev = "f037264d23e2472a444a157370647fcd601ed81b";
-      hash = "sha256-exHbecudAy57szL7kut7/fBYCoekEs3riZzhMtFWS/c=";
+      rev = "8b259763fdd23c46592fd4cdd30b4eea997d4b70";
+      hash = "sha256-yGkuD2jAG/ACSGkH1Cz8o23wHLtEqtNCUe2kS5OyC68=";
     };
 
     postPatch = ''
