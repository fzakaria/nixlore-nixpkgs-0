From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: add fractal, gtksourceview, inkscape, newsflash, papers, waybar
Date: Sun, 02 Aug 2026 23:16:41 +0000
Message-ID: <548611.patch.696788cc5cc7@nixpkgs.nixlore.dev>
In-Reply-To: <548611@nixpkgs.nixlore.dev>
References: <548611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548611/commits/696788cc5cc71478bdbec77f0dae4939ef3e33f6
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index b7111fedb63e..857588ec4f7a 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -92,10 +92,13 @@ let
       firefox-beta-unwrapped = linux;
       firefox-devedition = linux;
       firefox-devedition-unwrapped = linux;
+      fractal = linux;
       freecad = linux;
       gimp = linux;
       gpu-screen-recorder = linux;
       gst_all_1.gst-plugins-bad = linux;
+      gtksourceview = linux;
+      inkscape = linux;
       jellyfin-ffmpeg = linux;
       kdePackages.kdenlive = linux;
       krita = linux;
@@ -104,6 +107,7 @@ let
       meshlab = linux;
       mistral-rs = linux;
       monado = linux; # Failed in https://github.com/NixOS/nixpkgs/pull/233581
+      newsflash = linux;
       noisetorch = linux;
       obs-studio-plugins.obs-backgroundremoval = linux;
       octave = linux; # because depend on SuiteSparse which need rebuild when cuda enabled
@@ -113,6 +117,7 @@ let
       openmvs = linux;
       opentrack = linux;
       openvino = linux;
+      papers = linux;
       pixinsight = linux; # Failed in https://github.com/NixOS/nixpkgs/pull/233581
       qgis = linux;
       rtabmap = linux;
@@ -124,6 +129,7 @@ let
       truecrack-cuda = linux;
       tts = linux;
       ueberzugpp = linux; # Failed in https://github.com/NixOS/nixpkgs/pull/233581
+      waybar = linux;
       wyoming-faster-whisper = linux;
       xgboost = linux;
 
