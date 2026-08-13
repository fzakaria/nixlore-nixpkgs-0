From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-recorder: pin ffmpeg_8
Date: Thu, 13 Aug 2026 10:03:09 +0000
Message-ID: <552231.patch.fc31aa40b9bf@nixpkgs.nixlore.dev>
In-Reply-To: <552231@nixpkgs.nixlore.dev>
References: <552231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552231/commits/fc31aa40b9bf77889afbcf495f3161a026bcb80a
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-recorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wf/wf-recorder/package.nix b/pkgs/by-name/wf/wf-recorder/package.nix
index 2f5ee21236a8..ce5c4a7ec738 100644
--- a/pkgs/by-name/wf/wf-recorder/package.nix
+++ b/pkgs/by-name/wf/wf-recorder/package.nix
@@ -9,7 +9,7 @@
   wayland-scanner,
   wayland,
   wayland-protocols,
-  ffmpeg,
+  ffmpeg_8,
   x264,
   libpulseaudio,
   pipewire,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     wayland
     wayland-protocols
-    ffmpeg
+    ffmpeg_8
     x264
     libpulseaudio
     pipewire
