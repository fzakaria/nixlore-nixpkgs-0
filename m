From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] clutter-gst: fix homepage
Date: Sat, 26 Sep 2026 10:26:29 +0000
Message-ID: <567139.patch.002ad24aeb44@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/002ad24aeb444ccb9d299fdc9b22ae12460e99be
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clutter-gst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clutter-gst/package.nix b/pkgs/by-name/cl/clutter-gst/package.nix
index 29d424469a71..c9329b10f4d0 100644
--- a/pkgs/by-name/cl/clutter-gst/package.nix
+++ b/pkgs/by-name/cl/clutter-gst/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "GStreamer bindings for clutter";
 
-    homepage = "http://www.clutter-project.org/";
+    homepage = "https://gitlab.gnome.org/Archive/clutter-gst";
 
     license = lib.licenses.lgpl2Plus;
 
