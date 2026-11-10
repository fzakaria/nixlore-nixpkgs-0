From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] hyprlock: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:01 +0000
Message-ID: <586289.patch.739a150d0fdc@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/739a150d0fdcf2bdcf9ef531b6400092c1220a72
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlock/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index e8a287302210..8837bde1151a 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -4,11 +4,9 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  libGL,
   libxkbcommon,
   hyprgraphics,
   hyprlang,
-  hyprutils,
   hyprwayland-scanner,
   pam,
   sdbus-cpp_2,
@@ -16,11 +14,6 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  cairo,
-  file,
-  libjpeg,
-  libwebp,
-  pango,
   libdrm,
   libgbm,
   nix-update-script,
@@ -45,19 +38,12 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    cairo
-    file
     hyprgraphics
     hyprlang
-    hyprutils
     libdrm
-    libGL
-    libjpeg
-    libwebp
     libxkbcommon
     libgbm
     pam
-    pango
     sdbus-cpp_2
     systemdLibs
     wayland
