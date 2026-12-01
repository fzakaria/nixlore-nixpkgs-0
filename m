From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.upnext: 1.3.7 -> 1.4.1
Date: Tue, 01 Dec 2026 00:17:10 +0000
Message-ID: <595873.patch.605628da3fc4@nixpkgs.nixlore.dev>
In-Reply-To: <595873@nixpkgs.nixlore.dev>
References: <595873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595873/commits/605628da3fc4e32f3a473e2bc96340293d2202a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/upnext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
index 2723e58359eb..aa3c1c2f6b10 100644
--- a/pkgs/applications/video/kodi/addons/upnext/default.nix
+++ b/pkgs/applications/video/kodi/addons/upnext/default.nix
@@ -9,11 +9,11 @@
 buildKodiAddon rec {
   pname = "upnext";
   namespace = "service.upnext";
-  version = "1.3.7";
+  version = "1.4.1";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-JUTPxgk4R3ndcr089ukbfC3NBffxuFkXm6/UElqd92E=";
+    hash = "sha256-QSgib0iEN8EumzIbxbE7jQrwAupAdDgI2YLvFHK6xMs=";
   };
 
   passthru = {
