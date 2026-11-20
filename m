From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.upnext: 1.3.4 -> 1.3.7
Date: Fri, 20 Nov 2026 10:59:41 +0000
Message-ID: <590816.patch.8bafc0b678c4@nixpkgs.nixlore.dev>
In-Reply-To: <590816@nixpkgs.nixlore.dev>
References: <590816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590816/commits/8bafc0b678c447df5497d112d7364f93019a46ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/upnext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/upnext/default.nix b/pkgs/applications/video/kodi/addons/upnext/default.nix
index 208e11c3bf24..2723e58359eb 100644
--- a/pkgs/applications/video/kodi/addons/upnext/default.nix
+++ b/pkgs/applications/video/kodi/addons/upnext/default.nix
@@ -9,11 +9,11 @@
 buildKodiAddon rec {
   pname = "upnext";
   namespace = "service.upnext";
-  version = "1.3.4";
+  version = "1.3.7";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-ZEqrK8n6LIcew4416ZPvLZbMWy2qhuhkoHAWiJP15V0=";
+    hash = "sha256-JUTPxgk4R3ndcr089ukbfC3NBffxuFkXm6/UElqd92E=";
   };
 
   passthru = {
