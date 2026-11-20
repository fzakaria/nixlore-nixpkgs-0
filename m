From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-plugins: use ffmpeg-headless
Date: Fri, 20 Nov 2026 22:42:06 +0000
Message-ID: <591049.patch.4f873bc61872@nixpkgs.nixlore.dev>
In-Reply-To: <591049@nixpkgs.nixlore.dev>
References: <591049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591049/commits/4f873bc61872e7da3613f099643f3c90686020e1
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-plugins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index 0cdecfd9b168..b1221f383986 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -5,7 +5,7 @@
   lib,
   pkg-config,
   alsa-lib,
-  ffmpeg,
+  ffmpeg-headless,
   libjack2,
   libogg,
   libpulseaudio,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    ffmpeg
+    ffmpeg-headless
     libjack2
     libogg
     libpulseaudio
