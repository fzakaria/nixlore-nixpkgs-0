From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] hyprlauncher: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:03 +0000
Message-ID: <586289.patch.c8239c10fa89@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/c8239c10fa891acbaa970460ce4b652a3593b009
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlauncher/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlauncher/package.nix b/pkgs/by-name/hy/hyprlauncher/package.nix
index 5c73469158cc..c7cd952c1b8a 100644
--- a/pkgs/by-name/hy/hyprlauncher/package.nix
+++ b/pkgs/by-name/hy/hyprlauncher/package.nix
@@ -4,17 +4,12 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  aquamarine,
-  cairo,
-  hyprgraphics,
   hyprlang,
   hyprtoolkit,
-  hyprutils,
   hyprwire,
   libdrm,
   libqalculate,
   libxkbcommon,
-  pixman,
 }:
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
@@ -34,17 +29,12 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
-    hyprgraphics
     hyprlang
     hyprtoolkit
-    hyprutils
     hyprwire
     libdrm
     libqalculate
     libxkbcommon
-    pixman
   ];
 
   meta = {
