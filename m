From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] hyprland-guiutils: remove propagated deps
Date: Tue, 10 Nov 2026 17:53:02 +0000
Message-ID: <586289.patch.43fd59233a9f@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/43fd59233a9fca2d90f2ab78c2b9cc090dba9de3
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-guiutils/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-guiutils/package.nix b/pkgs/by-name/hy/hyprland-guiutils/package.nix
index 9837affe4efc..be44e3a82d20 100644
--- a/pkgs/by-name/hy/hyprland-guiutils/package.nix
+++ b/pkgs/by-name/hy/hyprland-guiutils/package.nix
@@ -4,17 +4,9 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  aquamarine,
-  cairo,
-  hyprgraphics,
   hyprlang,
   hyprtoolkit,
-  hyprutils,
-  libdrm,
-  libGL,
   libxkbcommon,
-  pango,
-  pixman,
   nix-update-script,
 }:
 
@@ -35,17 +27,9 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
-    hyprgraphics
     hyprlang
     hyprtoolkit
-    hyprutils
-    libdrm
-    libGL
     libxkbcommon
-    pango
-    pixman
   ];
 
   strictDeps = true;
