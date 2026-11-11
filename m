From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] avidemux: fetch patch from code.ffmpeg.org
Date: Wed, 11 Nov 2026 20:28:55 +0000
Message-ID: <586893.patch.d591f0356f5a@nixpkgs.nixlore.dev>
In-Reply-To: <586893@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893/commits/d591f0356f5a8ba8c2d6e58994c05aac8c6e7db3
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git.ffmpeg.org/gitweb now serves an Anubis challenge page instead of patches.
---
 pkgs/by-name/av/avidemux/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
index e08c57ac3b85..c9d6a141deb0 100644
--- a/pkgs/by-name/av/avidemux/package.nix
+++ b/pkgs/by-name/av/avidemux/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
       fetchpatch {
         # Backport fix for binutils-2.41.
         name = "binutils-2.41.patch";
-        url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/effadce6c756247ea8bae32dc13bb3e6f464f0eb";
+        url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/effadce6c756247ea8bae32dc13bb3e6f464f0eb.patch";
         hash = "sha256-s9PcYbt0mFb2wvgMcFL1J+2OS6Sxyd2wYkGzLr2qd9M=";
         stripLen = 1;
       }
