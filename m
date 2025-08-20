From: "teohz" <gitstuff@teohz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cctv-viewer: 0.1.9-unstable-2025-06-13 -> 0.1.9-dev
Date: Wed, 20 Aug 2025 13:32:41 +0000
Message-ID: <435266.patch.e5a680a91ead@nixpkgs.nixlore.dev>
In-Reply-To: <435266@nixpkgs.nixlore.dev>
References: <435266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435266/commits/e5a680a91ead3759095f583e975dafda297c6a49
X-GitHub-Login: teohz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/cctv-viewer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cc/cctv-viewer/package.nix b/pkgs/by-name/cc/cctv-viewer/package.nix
index 089b55b0c568..78fdeba0af46 100644
--- a/pkgs/by-name/cc/cctv-viewer/package.nix
+++ b/pkgs/by-name/cc/cctv-viewer/package.nix
@@ -10,14 +10,14 @@
   libva,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "cctv-viewer";
-  version = "0.1.9-unstable-2025-06-13";
+  version = "0.1.9-dev";
 
   src = fetchFromGitHub {
     owner = "iEvgeny";
     repo = "cctv-viewer";
-    rev = "8a8fff2612ae2123b8be156c954a29706383b480";
+    rev = "v${version}";
     hash = "sha256-Euw9S+iONAEENkFwo169x/+pcyeTXLe8wb70KKjv3bE=";
     fetchSubmodules = true;
   };
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "Viewer and mounter for video streams";
+    description = "A simple Qt application for simultaneously viewing multiple video streams. Designed for high performance and low latency. Based on ffmpeg.";
     homepage = "https://cctv-viewer.org";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ teohz ];
