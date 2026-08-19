From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gst_all_1.gst-rtsp-server: remove gettext from nativeBuildInputs
Date: Wed, 19 Aug 2026 11:19:01 +0000
Message-ID: <554253.patch.237ab0afa622@nixpkgs.nixlore.dev>
In-Reply-To: <554253@nixpkgs.nixlore.dev>
References: <554253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554253/commits/237ab0afa6224d7a69c02a6acad9c8b310a0e3b3
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/rtsp-server/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index 869bb93129a2..4ffc3157681d 100644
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
