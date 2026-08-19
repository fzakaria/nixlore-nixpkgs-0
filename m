From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gst_all_1.gst-rtsp-server: add maintainer tmarkus
Date: Wed, 19 Aug 2026 11:18:59 +0000
Message-ID: <554253.patch.94e8b38df560@nixpkgs.nixlore.dev>
In-Reply-To: <554253@nixpkgs.nixlore.dev>
References: <554253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554253/commits/94e8b38df560833483416ffa7cff76a4d9bdfe90
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/rtsp-server/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
index 6d5768568ba5..78eb82e22986 100644
--- a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
+++ b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
@@ -87,6 +87,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "gstreamer-rtsp-server-1.0" ];
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bkchr ];
+    maintainers = with lib.maintainers; [
+      bkchr
+      tmarkus
+    ];
   };
 })
