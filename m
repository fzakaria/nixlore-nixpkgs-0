From: "Christoph Hollizeck" <christoph.hollizeck@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: update ffmpeg in accordance with upstream
Date: Mon, 26 Oct 2026 13:55:55 +0000
Message-ID: <579228.patch.44e6444698d3@nixpkgs.nixlore.dev>
In-Reply-To: <579228@nixpkgs.nixlore.dev>
References: <579228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579228/commits/44e6444698d3e7105eab6a875b3a4ca00f55cee5
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vlc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 85270f9b69b6..924d1bfb6e1c 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -9,7 +9,7 @@
   faad2,
   fetchFromGitLab,
   fetchpatch,
-  ffmpeg_7,
+  ffmpeg_8,
   flac,
   flex,
   fluidsynth,
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     dbus
     faad2
-    ffmpeg_7
+    ffmpeg_8
     flac
     fluidsynth
     fontconfig
