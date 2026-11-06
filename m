From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.orftvthek: 1.0.3+matrix.1 -> 1.0.4+matrix.1
Date: Fri, 06 Nov 2026 15:46:10 +0000
Message-ID: <584060.patch.41fe78509adb@nixpkgs.nixlore.dev>
In-Reply-To: <584060@nixpkgs.nixlore.dev>
References: <584060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584060/commits/41fe78509adb2150920e61e863689b0641700ea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/orftvthek/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/orftvthek/default.nix b/pkgs/applications/video/kodi/addons/orftvthek/default.nix
index 76b354e9c652..d8ad96fb11a3 100644
--- a/pkgs/applications/video/kodi/addons/orftvthek/default.nix
+++ b/pkgs/applications/video/kodi/addons/orftvthek/default.nix
@@ -10,13 +10,13 @@
 buildKodiAddon rec {
   pname = "orftvthek";
   namespace = "plugin.video.orftvthek";
-  version = "1.0.3+matrix.1";
+  version = "1.0.4+matrix.1";
 
   src = fetchFromGitHub {
     owner = "s0faking";
     repo = namespace;
     rev = version;
-    hash = "sha256-HWx1Uj/yOJ5Tggyd8EJHyBfpUAbtfk89XpWTKzl6Ie0=";
+    hash = "sha256-HwogY6lXRSD6O8fYhnocbKupJ1ISo6lOQZV14xlGCvY=";
   };
 
   propagatedBuildInputs = [
