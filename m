From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlrender: build fix due to ffmpeg update
Date: Sun, 16 Nov 2025 10:37:45 +0000
Message-ID: <462183.patch.52d5ddcc69f4@nixpkgs.nixlore.dev>
In-Reply-To: <462183@nixpkgs.nixlore.dev>
References: <462183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462183/commits/52d5ddcc69f4648c80506ce561102195d4358de2
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlrender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlrender/package.nix b/pkgs/by-name/tl/tlrender/package.nix
index 81893619f5af..6704c5992565 100644
--- a/pkgs/by-name/tl/tlrender/package.nix
+++ b/pkgs/by-name/tl/tlrender/package.nix
@@ -7,7 +7,7 @@
 
   bzip2,
   feather-tk,
-  ffmpeg,
+  ffmpeg_7,
   freetype,
   glfw,
   imath,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableTiff [ libtiff ]
   ++ lib.optionals enablePng [ libpng ]
   ++ lib.optionals enableOpenexr [ openexr ]
-  ++ lib.optionals enableFfmpeg [ ffmpeg ]
+  ++ lib.optionals enableFfmpeg [ ffmpeg_7 ]
   ++ lib.optionals enableUsd [ openusd ];
 
   cmakeFlags = [
