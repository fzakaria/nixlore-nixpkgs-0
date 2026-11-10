From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] hyprpolkitagent: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:05 +0000
Message-ID: <586289.patch.945743f1dc59@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/945743f1dc59746dd7158453515d2d95fb37bcb7
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpolkitagent/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpolkitagent/package.nix b/pkgs/by-name/hy/hyprpolkitagent/package.nix
index f4323f0ffb49..2af74464edbc 100644
--- a/pkgs/by-name/hy/hyprpolkitagent/package.nix
+++ b/pkgs/by-name/hy/hyprpolkitagent/package.nix
@@ -4,18 +4,11 @@
   cmake,
   pkg-config,
   fetchFromGitHub,
-  hyprutils,
   hyprtoolkit,
-  hyprgraphics,
   hyprlang,
-  aquamarine,
-  pixman,
-  libdrm,
   sdbus-cpp_2,
   polkit,
   systemd,
-  cairo,
-  pango,
   libxkbcommon,
 }:
 gcc16Stdenv.mkDerivation (finalAttrs: {
@@ -35,18 +28,11 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    hyprutils
     hyprtoolkit
-    hyprgraphics
     hyprlang
-    aquamarine
-    pixman
-    libdrm
     sdbus-cpp_2
     polkit
     systemd
-    cairo
-    pango
     libxkbcommon
   ];
 
