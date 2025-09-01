From: "Daniel J. Rollins" <me@deej.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-plugins-rs: add inter to plugin list
Date: Mon, 01 Sep 2025 15:45:35 +0000
Message-ID: <439237.patch.d59883786cf8@nixpkgs.nixlore.dev>
In-Reply-To: <439237@nixpkgs.nixlore.dev>
References: <439237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439237/commits/d59883786cf8baa10d1318c52b415bc07086f31b
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/rs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
index 7bfb0fbfce5a..82d48c05cd31 100644
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ b/pkgs/development/libraries/gstreamer/rs/default.nix
@@ -50,6 +50,7 @@ let
     file = [ ];
     sodium = [ libsodium ];
     threadshare = [ ];
+    inter = [ ];
 
     # mux
     flavors = [ ];
