From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: add rewine as maintainer for some wayland-related packages
Date: Tue, 22 Jul 2025 12:54:17 +0000
Message-ID: <427438.patch.289d0df01d0a@nixpkgs.nixlore.dev>
In-Reply-To: <427438@nixpkgs.nixlore.dev>
References: <427438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427438/commits/289d0df01d0a2f6d266195b84d84c4fdcf2ccf0d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages were previously maintained by primeos who became inactive
and was removed in #415587, leaving some packages without a maintainer.

I'm taking over maintenance for these packages that I'm interested in:
  - swayidle
  - swaylock
  - wayland-utils
  - wev
  - wlsunset
  - wayland-protocols
---
 pkgs/by-name/sw/swayidle/package.nix             | 2 +-
 pkgs/by-name/sw/swaylock/package.nix             | 2 +-
 pkgs/by-name/wa/wayland-utils/package.nix        | 2 +-
 pkgs/by-name/we/wev/package.nix                  | 2 +-
 pkgs/by-name/wl/wlsunset/package.nix             | 2 +-
 pkgs/development/libraries/wayland/protocols.nix | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index 447fb3556b98..163f0283cd3f 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     mainProgram = "swayidle";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rewine ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/sw/swaylock/package.nix b/pkgs/by-name/sw/swaylock/package.nix
index 6fbb1f4a2705..be4d8de92b1c 100644
--- a/pkgs/by-name/sw/swaylock/package.nix
+++ b/pkgs/by-name/sw/swaylock/package.nix
@@ -66,6 +66,6 @@ stdenv.mkDerivation rec {
     mainProgram = "swaylock";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rewine ];
   };
 }
diff --git a/pkgs/by-name/wa/wayland-utils/package.nix b/pkgs/by-name/wa/wayland-utils/package.nix
index ad32f5b4b861..81b68206db66 100644
--- a/pkgs/by-name/wa/wayland-utils/package.nix
+++ b/pkgs/by-name/wa/wayland-utils/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.freedesktop.org/wayland/wayland-utils";
     license = licenses.mit; # Expat version
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rewine ];
     mainProgram = "wayland-info";
   };
 }
diff --git a/pkgs/by-name/we/wev/package.nix b/pkgs/by-name/we/wev/package.nix
index 49e7a054f891..1c7dba63dbf8 100644
--- a/pkgs/by-name/we/wev/package.nix
+++ b/pkgs/by-name/we/wev/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
       X11 tool xev.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rewine ];
     platforms = platforms.linux;
     mainProgram = "wev";
   };
diff --git a/pkgs/by-name/wl/wlsunset/package.nix b/pkgs/by-name/wl/wlsunset/package.nix
index 829d2358777c..321fbc1db3a3 100644
--- a/pkgs/by-name/wl/wlsunset/package.nix
+++ b/pkgs/by-name/wl/wlsunset/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     changelog = "https://git.sr.ht/~kennylevinsen/wlsunset/refs/${version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ rewine ];
     mainProgram = "wlsunset";
   };
 }
diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
index 43cf8ec3f397..55e9408461a3 100644
--- a/pkgs/development/libraries/wayland/protocols.nix
+++ b/pkgs/development/libraries/wayland/protocols.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/wayland/wayland-protocols";
     license = lib.licenses.mit; # Expat version
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ rewine ];
     pkgConfigModules = [ "wayland-protocols" ];
   };
 
