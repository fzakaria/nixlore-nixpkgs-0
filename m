From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.upnext: 1.1.9+matrix.1 -> 1.3.4
Date: Tue, 27 Oct 2026 10:36:24 +0000
Message-ID: <579619.patch.2308211d2e65@nixpkgs.nixlore.dev>
In-Reply-To: <579619@nixpkgs.nixlore.dev>
References: <579619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579619/commits/2308211d2e6589c13b501fb89f1dadbb9b41852e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/upnext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
index 09b3b9a558fd..208e11c3bf24 100644
--- a/pkgs/applications/video/kodi/addons/upnext/default.nix
+++ b/pkgs/applications/video/kodi/addons/upnext/default.nix
@@ -9,11 +9,11 @@
 buildKodiAddon rec {
   pname = "upnext";
   namespace = "service.upnext";
-  version = "1.1.9+matrix.1";
+  version = "1.3.4";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-oNUk80MEzK6Qssn1KjT6psPTazISRoUif1IMo+BKJxo=";
+    hash = "sha256-ZEqrK8n6LIcew4416ZPvLZbMWy2qhuhkoHAWiJP15V0=";
   };
 
   passthru = {
