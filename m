From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: drop unused systemd dependency
Date: Thu, 09 Oct 2025 21:30:31 +0000
Message-ID: <450452.patch.fa0f76385aa8@nixpkgs.nixlore.dev>
In-Reply-To: <450452@nixpkgs.nixlore.dev>
References: <450452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450452/commits/fa0f76385aa89cfcc63789fc748dfb14377190a0
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index f88a39248435..d737a2151097 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -35,7 +35,6 @@
   ncurses,
   spdlog,
   libxml2,
-  systemd,
   alsa-lib,
   libGLU,
   libGL,
@@ -323,7 +322,6 @@ stdenv.mkDerivation (
       libvorbis
       flac
       libxslt
-      systemd
       lzo
       libcdio
       libmodplug
@@ -489,7 +487,6 @@ stdenv.mkDerivation (
             lib.makeLibraryPath (
               [
                 curl
-                systemd
                 libmad
                 libcec
                 libcec_platform
