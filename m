From: "FraioVeio" <fraiomobile@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anydesk: add missing aarch64 dependencies (wayland, libepoxy, libxkbcommon)
Date: Fri, 24 Apr 2026 09:39:54 +0000
Message-ID: <513036.patch.a05be61176ac@nixpkgs.nixlore.dev>
In-Reply-To: <513036@nixpkgs.nixlore.dev>
References: <513036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513036/commits/a05be61176ac5862add4ee6d4f31acc9e8d5fa7c
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anydesk/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 3d1e6d1a197b..53c66a76dbef 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -42,6 +42,9 @@
   copyDesktopItems,
   pulseaudio,
   udev,
+  libxkbcommon,
+  wayland,
+  libepoxy,
 }:
 
 let
@@ -100,6 +103,9 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxrender
     udev
+    libxkbcommon
+    wayland
+    libepoxy
   ];
 
   nativeBuildInputs = [
@@ -188,6 +194,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     mainProgram = "anydesk";
-    maintainers = [ ];
+    maintainers = [ fraioveio ];
   };
 })
