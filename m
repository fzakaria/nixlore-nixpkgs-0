From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-hyprland: add missing dependencies
Date: Mon, 09 Nov 2026 15:36:36 +0000
Message-ID: <585533.patch.5b20cc8bae39@nixpkgs.nixlore.dev>
In-Reply-To: <585533@nixpkgs.nixlore.dev>
References: <585533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585533/commits/5b20cc8bae39e6852716cfa0a0216942d1d1a715
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
index 2bfc42ea2200..7afecccef265 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -15,9 +15,11 @@
   hyprtoolkit,
   hyprutils,
   hyprwayland-scanner,
+  libGL,
   libdrm,
   libgbm,
   libuuid,
+  pango,
   pipewire,
   sdbus-cpp_2,
   slurp,
@@ -56,9 +58,11 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     hyprlang
     hyprtoolkit
     hyprutils
+    libGL
     libdrm
     libgbm
     libuuid
+    pango
     pipewire
     sdbus-cpp_2
     wayland
