From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camera-streamer: replace ffmpeg with ffmpeg-headless
Date: Mon, 02 Nov 2026 18:58:23 +0000
Message-ID: <582353.patch.e6f952b552e6@nixpkgs.nixlore.dev>
In-Reply-To: <582353@nixpkgs.nixlore.dev>
References: <582353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582353/commits/e6f952b552e62ea106a1a921616917dee7bc6d9f
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camera-streamer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/camera-streamer/package.nix b/pkgs/by-name/ca/camera-streamer/package.nix
index 875bbaeb22f2..60c21ecf6d88 100644
--- a/pkgs/by-name/ca/camera-streamer/package.nix
+++ b/pkgs/by-name/ca/camera-streamer/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   which,
   xxd,
-  ffmpeg,
+  ffmpeg-headless,
   libcamera,
   live555,
   openssl,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    ffmpeg
+    ffmpeg-headless
     libcamera
     live555
     openssl
