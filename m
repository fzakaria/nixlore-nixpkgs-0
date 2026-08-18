From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gst_all_1.gst-rtsp-server: remove gettext from nativeBuildInputs
Date: Tue, 18 Aug 2026 14:29:40 +0000
Message-ID: <553945.patch.629764b9987a@nixpkgs.nixlore.dev>
In-Reply-To: <553945@nixpkgs.nixlore.dev>
References: <553945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553945/commits/629764b9987a3e5e4c37098d465d201ac775246f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/rtsp-server/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index b0c4f678e6ec..cedeebf672e3 100644
--- a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
+++ b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
@@ -9,7 +9,6 @@
   ninja,
   pkg-config,
   python3,
-  gettext,
   gst-plugins-base,
   gst-plugins-bad,
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
@@ -44,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     meson
     ninja
-    gettext
     pkg-config
     python3
   ]
