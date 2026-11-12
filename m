From: "gitman-101111" <development@spamfolder.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] livekit-libwebrtc: use ffmpeg_9
Date: Thu, 12 Nov 2026 00:38:18 +0000
Message-ID: <586977.patch.696c95a66898@nixpkgs.nixlore.dev>
In-Reply-To: <586977@nixpkgs.nixlore.dev>
References: <586977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586977/commits/696c95a66898d431023a92098e1cea4399d0029d
X-GitHub-Login: gitman-101111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix | 4 ++--
 pkgs/by-name/li/livekit-libwebrtc/package.nix           | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix b/pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix
index d2a3e1772b72..c42d0cac638e 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/mkSystemLibraries.nix
@@ -10,7 +10,7 @@
   libxml2,
   libxslt,
   minizip,
-  ffmpeg_8,
+  ffmpeg_9,
 }:
 {
   "brotli" = {
@@ -58,7 +58,7 @@
     path = "third_party/zlib/BUILD.gn";
   };
   "ffmpeg" = {
-    package = ffmpeg_8;
+    package = ffmpeg_9;
     path = "third_party/ffmpeg/BUILD.gn";
   };
 }
diff --git a/pkgs/by-name/li/livekit-libwebrtc/package.nix b/pkgs/by-name/li/livekit-libwebrtc/package.nix
index bbe8a140b8cd..51d58204cf39 100644
--- a/pkgs/by-name/li/livekit-libwebrtc/package.nix
+++ b/pkgs/by-name/li/livekit-libwebrtc/package.nix
@@ -27,7 +27,7 @@
   libxml2,
   libxslt,
   minizip,
-  ffmpeg_8,
+  ffmpeg_9,
   libepoxy,
   libgbm,
   libGL,
@@ -74,7 +74,7 @@ let
       libxml2
       libxslt
       minizip
-      ffmpeg_8
+      ffmpeg_9
       ;
   };
 in
