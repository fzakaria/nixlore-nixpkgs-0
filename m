From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pkgs/top-level/pkg-config: change references to gst_all_1 packages to top level in pkgs-config-data.json
Date: Mon, 16 Nov 2026 03:03:05 +0000
Message-ID: <588864.patch.33c32d7c4e84@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/33c32d7c4e841251c7041287defe2e09cad5bc4c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/pkg-config/pkg-config-data.json | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 70e39cce95fb..657007d8e509 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -271,31 +271,26 @@
     },
     "gstreamer-audio-1.0": {
       "attrPath": [
-        "gst_all_1",
         "gst-plugins-base"
       ]
     },
     "gstreamer-base-1.0": {
       "attrPath": [
-        "gst_all_1",
         "gst-plugins-base"
       ]
     },
     "gstreamer-controller-1.0": {
       "attrPath": [
-        "gst_all_1",
         "gstreamer"
       ]
     },
     "gstreamer-net-1.0": {
       "attrPath": [
-        "gst_all_1",
         "gst-plugins-base"
       ]
     },
     "gstreamer-video-1.0": {
       "attrPath": [
-        "gst_all_1",
         "gst-plugins-base"
       ]
     },
