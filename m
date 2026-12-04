From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/42] fancy-cat: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:20 +0000
Message-ID: <597288.patch.350b14fe6547@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/350b14fe654744507a89c99f5e2059e16cc9df3d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf5cb27d3c8a5e326c6243ba6166cccd868102fd)
---
 pkgs/by-name/fa/fancy-cat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fancy-cat/package.nix b/pkgs/by-name/fa/fancy-cat/package.nix
index 104774161b6a..ec2a4e5c8ec4 100644
--- a/pkgs/by-name/fa/fancy-cat/package.nix
+++ b/pkgs/by-name/fa/fancy-cat/package.nix
@@ -7,7 +7,7 @@
   jbig2dec,
   lib,
   libjpeg,
-  libz,
+  zlib,
   mujs,
   mupdf,
   openjpeg,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     openjpeg
     gumbo
     mujs
-    libz
+    zlib
   ];
 
   dontSetZigDefaultFlags = true;
