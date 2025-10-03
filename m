From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basiliskii: upgrade to gtk3
Date: Fri, 03 Oct 2025 21:09:45 +0000
Message-ID: <448339.patch.144e72a52814@nixpkgs.nixlore.dev>
In-Reply-To: <448339@nixpkgs.nixlore.dev>
References: <448339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448339/commits/144e72a528141bd2a2d26de3db879505980aef21
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basiliskii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basiliskii/package.nix b/pkgs/by-name/ba/basiliskii/package.nix
index b6b5f257f45b..9b7496745aed 100644
--- a/pkgs/by-name/ba/basiliskii/package.nix
+++ b/pkgs/by-name/ba/basiliskii/package.nix
@@ -6,7 +6,7 @@
   automake,
   pkg-config,
   SDL2,
-  gtk2,
+  gtk3,
   mpfr,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     SDL2
-    gtk2
+    gtk3
     mpfr
   ];
   preConfigure = ''
