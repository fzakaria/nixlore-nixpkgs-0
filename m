From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] webcamoid: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:32 +0000
Message-ID: <452012.patch.ead6944fa242@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/ead6944fa242c4b35e82fb47ed444fc53534ad79
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this project only depends on the v4l libraries, not the utilities
---
 pkgs/by-name/we/webcamoid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webcamoid/package.nix b/pkgs/by-name/we/webcamoid/package.nix
index ec7e3e6d6900..f2a5527bcf57 100644
--- a/pkgs/by-name/we/webcamoid/package.nix
+++ b/pkgs/by-name/we/webcamoid/package.nix
@@ -11,7 +11,7 @@
   libpulseaudio,
   alsa-lib,
   jack2,
-  v4l-utils,
+  libv4l,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libpulseaudio
     jack2
-    v4l-utils
+    libv4l
   ];
 
   nativeBuildInputs = [
