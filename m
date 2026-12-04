From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/42] magicq: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:35 +0000
Message-ID: <597288.patch.4e767caa193c@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/4e767caa193cdc722d85cab2e2a305b58dcdd02d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a43a280dc4b7155757d7648db21ffa7c906ac1f7)
---
 pkgs/by-name/ma/magicq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
index 6c132b3de462..a31497df470b 100644
--- a/pkgs/by-name/ma/magicq/package.nix
+++ b/pkgs/by-name/ma/magicq/package.nix
@@ -16,7 +16,7 @@
   qt6Packages,
   libusb-compat-0_1,
   libusb1,
-  libz,
+  zlib,
   portaudio,
   libtommath,
   kissfftFloat,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qzxing
     libusb-compat-0_1
     libusb1
-    libz
+    zlib
     portaudio
     kissfftFloat
     (pugixml.override {
