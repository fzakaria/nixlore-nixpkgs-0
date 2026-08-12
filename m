From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gst_all_1.gst-plugins-bad: unset meta.mainProgram
Date: Wed, 12 Aug 2026 11:53:52 +0000
Message-ID: <551844.patch.062b9a45a5e5@nixpkgs.nixlore.dev>
In-Reply-To: <551844@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844/commits/062b9a45a5e567001a0135e85f6dbd80a2d0de2d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/bad/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 4299e613e7fc..0320343c7979 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -441,7 +441,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "GStreamer Bad Plugins";
-    mainProgram = "gst-transcoder-1.0";
     homepage = "https://gstreamer.freedesktop.org";
     longDescription = ''
       a set of plug-ins that aren't up to par compared to the
