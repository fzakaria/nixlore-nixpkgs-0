From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mplayer: fix ffmpeg dependency
Date: Sun, 16 Nov 2025 11:28:03 +0000
Message-ID: <462199.patch.0a9328ae2aad@nixpkgs.nixlore.dev>
In-Reply-To: <462199@nixpkgs.nixlore.dev>
References: <462199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462199/commits/0a9328ae2aade6bb224c7b2a59d94a158d6ff084
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mplayer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
index 24b4f947a99b..c219a8392bf3 100644
--- a/pkgs/applications/video/mplayer/default.nix
+++ b/pkgs/applications/video/mplayer/default.nix
@@ -7,7 +7,7 @@
   pkg-config,
   freetype,
   yasm,
-  ffmpeg,
+  ffmpeg_7,
   aalibSupport ? true,
   aalib,
   fontconfigSupport ? true,
@@ -140,7 +140,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     freetype
-    ffmpeg
+    ffmpeg_7
   ]
   ++ lib.optional aalibSupport aalib
   ++ lib.optional fontconfigSupport fontconfig
