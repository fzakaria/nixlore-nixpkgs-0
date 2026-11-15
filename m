From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] gst_all_1.gst-plugins-good: remove superseded patches
Date: Sun, 15 Nov 2026 18:10:33 +0000
Message-ID: <588689.patch.3f9ebc29119a@nixpkgs.nixlore.dev>
In-Reply-To: <588689@nixpkgs.nixlore.dev>
References: <588689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588689/commits/3f9ebc29119a39c348a4c3f23c3dfa84e6947f94
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: superseded patches only introduced in stable
---
 .../libraries/gstreamer/good/default.nix      | 20 -------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index b40675d820b4..9c531daf1486 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -95,26 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./souploader.diff {
       nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
     })
-    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/11262
-    (fetchpatch {
-      name = "GStreamer-SA-2026-0021-1.patch";
-      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/35a905a92f4cfc85941c6c820009ac9219f755b2.patch";
-      sha256 = "sha256-1SgQo+wb2Adcgrz3zn6/qn248vnBdPuk2oJ1v9+Dbzo=";
-      stripLen = 2;
-    })
-    (fetchpatch {
-      name = "GStreamer-SA-2026-0021-2.patch";
-      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/0d819ceb654b06bbdd54381da5363c16751758a2.patch";
-      sha256 = "sha256-a8P1YxLNMkYka01+8MhBO+uSzGbR186sumlQk5LuGfY=";
-      stripLen = 2;
-    })
-    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/11263
-    (fetchpatch {
-      name = "GStreamer-SA-2026-0022.patch";
-      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/6db6dd058ebc3607452311b7dc47b0359b40b293.patch";
-      sha256 = "sha256-gaBUpEdZB0PrnI1IR53jtM0kecHpUIzavUdADN1NNlQ=";
-      stripLen = 2;
-    })
   ];
 
   strictDeps = true;
