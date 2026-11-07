From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openimageio: build with openjpeg for JPEG2000 support
Date: Sat, 07 Nov 2026 04:04:38 +0000
Message-ID: <584261.patch.784f619d27c2@nixpkgs.nixlore.dev>
In-Reply-To: <584261@nixpkgs.nixlore.dev>
References: <584261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584261/commits/784f619d27c260e4b1ea9896362659a6172a0a4e
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Desired for Blender tests.
---
 pkgs/by-name/op/openimageio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index d8acab820ad9..de6251fba249 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -16,6 +16,7 @@
   libwebp,
   opencolorio,
   openexr,
+  openjpeg,
   openjph,
   ptex,
   python3Packages,
@@ -60,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libultrahdr
     opencolorio
     openexr
+    openjpeg
     openjph
     ptex
     robin-map
