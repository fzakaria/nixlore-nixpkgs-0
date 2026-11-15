From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audiowaveform: 1.10.3 -> 1.11.1
Date: Sun, 15 Nov 2026 15:37:03 +0000
Message-ID: <588636.patch.c7b5931fd57b@nixpkgs.nixlore.dev>
In-Reply-To: <588636@nixpkgs.nixlore.dev>
References: <588636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588636/commits/c7b5931fd57b45ec4c3133946919651b10b78889
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiowaveform/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/au/audiowaveform/package.nix b/pkgs/by-name/au/audiowaveform/package.nix
index 6e9bbc5631c7..4cda32d3c614 100644
--- a/pkgs/by-name/au/audiowaveform/package.nix
+++ b/pkgs/by-name/au/audiowaveform/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   cmake,
   gtest,
   boost,
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "audiowaveform";
-  version = "1.10.3";
+  version = "1.11.1";
 
-  src = fetchFromGitHub {
-    owner = "bbc";
+  src = fetchFromCodeberg {
+    owner = "chrisn";
     repo = "audiowaveform";
     tag = version;
-    sha256 = "sha256-7pcYxl6m7mkoXGawA3gr8NTfkJlkgl+DtK79CA8dRec=";
+    sha256 = "sha256-n5J7TzA3uRXUzqYR2lGNzHkWeFH2SkghqWMBKWARHzo=";
   };
 
   cmakeFlags = [
@@ -53,8 +53,8 @@ stdenv.mkDerivation rec {
       audiowaveform is a C++ command-line application that generates waveform data from either MP3, WAV, FLAC, or Ogg Vorbis format audio files.
       Waveform data can be used to produce a visual rendering of the audio, similar in appearance to audio editing applications.
     '';
-    homepage = "https://github.com/bbc/audiowaveform";
-    changelog = "https://github.com/bbc/audiowaveform/blob/${version}/CHANGELOG.md";
+    homepage = "https://codeberg.org/chrisn/audiowaveform";
+    changelog = "https://codeberg.org/chrisn/audiowaveform/src/tag/${version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ edbentley ];
