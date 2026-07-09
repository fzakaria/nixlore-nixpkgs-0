From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtx: 3.0.1 -> 3.0.2
Date: Thu, 09 Jul 2026 09:56:47 +0000
Message-ID: <539926.patch.eb516b012fa1@nixpkgs.nixlore.dev>
In-Reply-To: <539926@nixpkgs.nixlore.dev>
References: <539926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539926/commits/eb516b012fa17933856a325bc9b0c0b987fd397d
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtx/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtx/package.nix b/pkgs/by-name/ws/wsjtx/package.nix
index 38c063c47313..d26092866957 100644
--- a/pkgs/by-name/ws/wsjtx/package.nix
+++ b/pkgs/by-name/ws/wsjtx/package.nix
@@ -6,8 +6,8 @@
   asciidoctor,
   cmake,
   nix-update-script,
-  gitUpdater,
   pkg-config,
+  portaudio,
   fftw,
   fftwFloat,
   gfortran,
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wsjtx";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchFromGitHub {
     owner = "WSJTX";
     repo = "wsjtx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Agm6lvzH3sgBatOBpYV3/CoyNJsO7Sw9mD/wewJ1DM=";
+    hash = "sha256-PompKWVxPpF3ie811tqy8bplnULyXdenBrR/pHvtM08=";
   };
 
   nativeBuildInputs = [
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwFloat
     hamlib_4
     libusb1
+    portaudio
     qt5.qtbase
     qt5.qtmultimedia
     qt5.qtserialport
