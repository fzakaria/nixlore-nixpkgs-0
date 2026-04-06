From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfwbar: 1.0_beta16.1 -> 1.0_beta17
Date: Mon, 06 Apr 2026 15:42:13 +0000
Message-ID: <507301.patch.943affec9c38@nixpkgs.nixlore.dev>
In-Reply-To: <507301@nixpkgs.nixlore.dev>
References: <507301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507301/commits/943affec9c3815607d9b54aa2dde8b96d3bb7eeb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LBCrion/sfwbar/compare/v1.0_beta16.1...v1.0_beta17

Changelog: https://github.com/LBCrion/sfwbar/releases/tag/v1.0_beta17
---
 pkgs/by-name/sf/sfwbar/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sf/sfwbar/package.nix b/pkgs/by-name/sf/sfwbar/package.nix
index 8f832c00e8c8..aeeff1bdccf9 100644
--- a/pkgs/by-name/sf/sfwbar/package.nix
+++ b/pkgs/by-name/sf/sfwbar/package.nix
@@ -11,6 +11,7 @@
   libpulseaudio,
   libmpdclient,
   libxkbcommon,
+  pipewire,
   alsa-lib,
   makeWrapper,
   docutils,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sfwbar";
-  version = "1.0_beta16.1";
+  version = "1.0_beta17";
 
   src = fetchFromGitHub {
     owner = "LBCrion";
     repo = "sfwbar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WA9BXX+0VR8eSdHOYLs+DoazBqVwMllQSxkubq4SkWo=";
+    hash = "sha256-xenXcGo5kdntOsSOlXaYA9WZ9Ed0hncGlb5Jgv6rbio=";
   };
 
   buildInputs = [
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libmpdclient
     libxkbcommon
+    pipewire
     alsa-lib
     docutils # for rst2man
   ];
