From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] hyprshutdown: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:08 +0000
Message-ID: <586289.patch.0416cf4f7cfb@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/0416cf4f7cfb277a8fcf9437e4b1b12cb2134ebc
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprshutdown/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/hy/hyprshutdown/package.nix b/pkgs/by-name/hy/hyprshutdown/package.nix
index b1da70e88410..dbe12610fab9 100644
--- a/pkgs/by-name/hy/hyprshutdown/package.nix
+++ b/pkgs/by-name/hy/hyprshutdown/package.nix
@@ -5,13 +5,7 @@
   cmake,
   pkg-config,
   hyprtoolkit,
-  hyprutils,
-  pixman,
-  libdrm,
   glaze,
-  aquamarine,
-  hyprgraphics,
-  cairo,
   nix-update-script,
   versionCheckHook,
 }:
@@ -34,12 +28,6 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     hyprtoolkit
-    hyprutils
-    pixman
-    libdrm
-    aquamarine
-    hyprgraphics
-    cairo
     (glaze.override { enableSSL = false; })
   ];
 
