From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] xdg-desktop-portal-hyprland: remove propagated dependencies
Date: Tue, 10 Nov 2026 17:53:10 +0000
Message-ID: <586289.patch.7c5629c633f9@nixpkgs.nixlore.dev>
In-Reply-To: <586289@nixpkgs.nixlore.dev>
References: <586289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586289/commits/7c5629c633f951b960005ec2a28a4480102e74d6
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xd/xdg-desktop-portal-hyprland/package.nix   | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
index 7afecccef265..3b069f6a3dc1 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -6,24 +6,16 @@
   makeWrapper,
   pkg-config,
   nix-update-script,
-  aquamarine,
-  cairo,
   grim,
-  hyprgraphics,
   hyprland-protocols,
   hyprlang,
   hyprtoolkit,
-  hyprutils,
   hyprwayland-scanner,
-  libGL,
-  libdrm,
   libgbm,
   libuuid,
-  pango,
   pipewire,
   sdbus-cpp_2,
   slurp,
-  wayland,
   wayland-protocols,
   wayland-scanner,
   debug ? false,
@@ -51,21 +43,13 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    aquamarine
-    cairo
-    hyprgraphics
     hyprland-protocols
     hyprlang
     hyprtoolkit
-    hyprutils
-    libGL
-    libdrm
     libgbm
     libuuid
-    pango
     pipewire
     sdbus-cpp_2
-    wayland
     wayland-protocols
     wayland-scanner
   ];
