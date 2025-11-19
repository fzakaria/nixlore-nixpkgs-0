From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslviewer: Force ffmpeg v7 as it fails to build with v8
Date: Wed, 19 Nov 2025 07:39:14 +0000
Message-ID: <463114.patch.cc4213f4e11e@nixpkgs.nixlore.dev>
In-Reply-To: <463114@nixpkgs.nixlore.dev>
References: <463114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463114/commits/cc4213f4e11ea5f41f5044a54d3627916d14a11c
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslviewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index 71b4724cd8a3..69e934c20603 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -12,7 +12,7 @@
   libXi,
   libXext,
   libGLU,
-  ffmpeg,
+  ffmpeg_7,
   ncurses,
 }:
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libXext
     libGLU
     ncurses
-    ffmpeg
+    ffmpeg_7
   ];
 
   cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.20" ];
