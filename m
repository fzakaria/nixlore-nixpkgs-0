From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] installer: remove all deprecated sd-image
Date: Thu, 22 Jan 2026 15:55:18 +0000
Message-ID: <482728.patch.582dc4aab06d@nixpkgs.nixlore.dev>
In-Reply-To: <482728@nixpkgs.nixlore.dev>
References: <482728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482728/commits/582dc4aab06d42cc2d2797d8280d5fec93ca345d
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since commit 68afbf9d6385("installer: add deprecation warning about
sd-card file move"), it has been 5 years passed, and this should be
sufficient before the final deletion.

Signed-off-by: Cryolitia PukNgae <Cryolitia@gmail.com>
---
 .../cd-dvd/sd-image-aarch64-new-kernel.nix         | 14 --------------
 .../modules/installer/cd-dvd/sd-image-aarch64.nix  | 14 --------------
 .../cd-dvd/sd-image-armv7l-multiplatform.nix       | 14 --------------
 .../installer/cd-dvd/sd-image-raspberrypi.nix      | 14 --------------
 nixos/modules/installer/cd-dvd/sd-image.nix        | 14 --------------
 5 files changed, 70 deletions(-)
 delete mode 100644 nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/sd-image.nix

diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
deleted file mode 100644
index 997423e45257..000000000000
--- a/nixos/modules/installer/cd-dvd/sd-image-aarch64-new-kernel.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, ... }:
-{
-  imports = [
-    ../sd-card/sd-image-aarch64-new-kernel-installer.nix
-  ];
-  config = {
-    warnings = [
-      ''
-        .../cd-dvd/sd-image-aarch64-new-kernel.nix is deprecated and will eventually be removed.
-        Please switch to .../sd-card/sd-image-aarch64-new-kernel-installer.nix, instead.
-      ''
-    ];
-  };
-}
diff --git a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix b/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
deleted file mode 100644
index e7afffb81a5a..000000000000
--- a/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, ... }:
-{
-  imports = [
-    ../sd-card/sd-image-aarch64-installer.nix
-  ];
-  config = {
-    warnings = [
-      ''
-        .../cd-dvd/sd-image-aarch64.nix is deprecated and will eventually be removed.
-        Please switch to .../sd-card/sd-image-aarch64-installer.nix, instead.
-      ''
-    ];
-  };
-}
diff --git a/nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
deleted file mode 100644
index c16b82256b4f..000000000000
--- a/nixos/modules/installer/cd-dvd/sd-image-armv7l-multiplatform.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, ... }:
-{
-  imports = [
-    ../sd-card/sd-image-armv7l-multiplatform-installer.nix
-  ];
-  config = {
-    warnings = [
-      ''
-        .../cd-dvd/sd-image-armv7l-multiplatform.nix is deprecated and will eventually be removed.
-        Please switch to .../sd-card/sd-image-armv7l-multiplatform-installer.nix, instead.
-      ''
-    ];
-  };
-}
diff --git a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix b/nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
deleted file mode 100644
index b870d3a8b24e..000000000000
--- a/nixos/modules/installer/cd-dvd/sd-image-raspberrypi.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, ... }:
-{
-  imports = [
-    ../sd-card/sd-image-raspberrypi-installer.nix
-  ];
-  config = {
-    warnings = [
-      ''
-        .../cd-dvd/sd-image-raspberrypi.nix is deprecated and will eventually be removed.
-        Please switch to .../sd-card/sd-image-raspberrypi-installer.nix, instead.
-      ''
-    ];
-  };
-}
diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
deleted file mode 100644
index 8f8efff4d41d..000000000000
--- a/nixos/modules/installer/cd-dvd/sd-image.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ config, ... }:
-{
-  imports = [
-    ../sd-card/sd-image.nix
-  ];
-  config = {
-    warnings = [
-      ''
-        .../cd-dvd/sd-image.nix is deprecated and will eventually be removed.
-        Please switch to .../sd-card/sd-image.nix, instead.
-      ''
-    ];
-  };
-}
