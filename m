From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] daggerfall-unity: Sort package lists
Date: Tue, 24 Feb 2026 18:23:27 +0000
Message-ID: <493743.patch.e11d24eb1f24@nixpkgs.nixlore.dev>
In-Reply-To: <493743@nixpkgs.nixlore.dev>
References: <493743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493743/commits/e11d24eb1f2429c5391442ff6ac075a4a7c1f74f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daggerfall-unity/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index 96c438c078c1..2a94cbc6b451 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -6,14 +6,14 @@
   fetchzip,
   lib,
   libGL,
-  libxscrnsaver,
+  libpulseaudio,
+  libudev0-shim,
   libxcursor,
   libxi,
   libxinerama,
   libxrandr,
+  libxscrnsaver,
   libxxf86vm,
-  libpulseaudio,
-  libudev0-shim,
   makeDesktopItem,
   nix-update-script,
   stdenv,
@@ -57,14 +57,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libGL
-    libxscrnsaver
+    libpulseaudio
+    libudev0-shim
     libxcursor
     libxi
     libxinerama
     libxrandr
+    libxscrnsaver
     libxxf86vm
-    libpulseaudio
-    libudev0-shim
     vulkan-loader
     zlib
   ];
