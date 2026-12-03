From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/42] magicq: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:46 +0000
Message-ID: <597089.patch.a43a280dc4b7@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/a43a280dc4b7155757d7648db21ffa7c906ac1f7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
