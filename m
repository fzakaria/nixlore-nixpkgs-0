From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyanrip: pin to ffmpeg_8
Date: Sun, 30 Aug 2026 08:40:25 +0000
Message-ID: <557931.patch.238bcb61486a@nixpkgs.nixlore.dev>
In-Reply-To: <557931@nixpkgs.nixlore.dev>
References: <557931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557931/commits/238bcb61486a690042397322743e7674c2865a91
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't had a release, and it's broken with ffmpeg 9.
---
 pkgs/by-name/cy/cyanrip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyanrip/package.nix b/pkgs/by-name/cy/cyanrip/package.nix
index f3191094d3eb..53fff4cec8d9 100644
--- a/pkgs/by-name/cy/cyanrip/package.nix
+++ b/pkgs/by-name/cy/cyanrip/package.nix
@@ -5,7 +5,7 @@
   meson,
   ninja,
   pkg-config,
-  ffmpeg-headless,
+  ffmpeg_8-headless,
   libcdio,
   libcdio-paranoia,
   libmusicbrainz,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg-headless
+    ffmpeg_8-headless
     libcdio
     libcdio-paranoia
     libmusicbrainz
