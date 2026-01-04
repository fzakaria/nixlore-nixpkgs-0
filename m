From: "RudiOnTheAir" <newsletter@schwoon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stereotool: fix libxpm scope
Date: Sun, 04 Jan 2026 16:19:30 +0000
Message-ID: <476889.patch.2a204acdb976@nixpkgs.nixlore.dev>
In-Reply-To: <476889@nixpkgs.nixlore.dev>
References: <476889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476889/commits/2a204acdb976e4d3848dadd4455ee5b4f26d9a5c
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stereotool/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index dfbda052aa04..d1ea7da30742 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -3,9 +3,9 @@
   stdenv,
   fetchurl,
   autoPatchelfHook,
-  libX11,
-  libXpm,
-  libXfixes,
+  libx11,
+  libxpm,
+  libxfixes,
   jack2,
   alsa-lib,
   bzip2,
@@ -153,13 +153,13 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libX11
+    libx11
     alsa-lib
     bzip2
     zlib
-    libXpm
+    libxpm
     libgcc
-    libXfixes
+    libxfixes
     jack2
   ];
 
