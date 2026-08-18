From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gst_all_1.gst-libav: remove unused -dev output
Date: Tue, 18 Aug 2026 14:32:21 +0000
Message-ID: <553947.patch.c1e1f95922c2@nixpkgs.nixlore.dev>
In-Reply-To: <553947@nixpkgs.nixlore.dev>
References: <553947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553947/commits/c1e1f95922c21517f26ff12aa9773b3b94b5ff1e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/libav/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index f9cabab17180..6dc5f3abd6e4 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -21,11 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gst-libav";
   version = "1.28.6";
 
-  outputs = [
-    "out"
-    "dev"
-  ];
-
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-${finalAttrs.version}.tar.xz";
     hash = "sha256-cebq+0//KmbRuwuo0HgiTf5+M5cwfYwLuj3CNgbgj1E=";
