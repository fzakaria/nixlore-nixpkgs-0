From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add libdecor
Date: Tue, 04 Aug 2026 18:42:11 +0000
Message-ID: <549244.patch.4a6c056ff0f9@nixpkgs.nixlore.dev>
In-Reply-To: <549244@nixpkgs.nixlore.dev>
References: <549244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549244/commits/4a6c056ff0f9d57fa13e63871ac998854252894e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/546454

Needed for window decorations on Wayland on some compositors

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/pr/prismlauncher/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index ec5a189be201..bc8ac03846f4 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -11,14 +11,15 @@
   kdePackages,
   lib,
   libGL,
+  libdecor,
+  libjack2,
+  libpulseaudio,
+  libusb1,
   libx11,
   libxcursor,
   libxext,
   libxrandr,
   libxxf86vm,
-  libjack2,
-  libpulseaudio,
-  libusb1,
   openal,
   pciutils,
   pipewire,
@@ -105,6 +106,7 @@ symlinkJoin {
         libxrandr
         libxxf86vm
         wayland
+        libdecor
 
         udev # oshi
 
