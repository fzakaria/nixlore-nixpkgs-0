From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.raiplay: 4.1.2 -> 4.6.0
Date: Fri, 18 Sep 2026 13:03:17 +0000
Message-ID: <564587.patch.845eda465991@nixpkgs.nixlore.dev>
In-Reply-To: <564587@nixpkgs.nixlore.dev>
References: <564587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564587/commits/845eda46599151cff43f8e6c1864774bf483b75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/raiplay/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/raiplay/default.nix b/pkgs/applications/video/kodi/addons/raiplay/default.nix
index 640f4c59d4ea..cfef93416a15 100644
--- a/pkgs/applications/video/kodi/addons/raiplay/default.nix
+++ b/pkgs/applications/video/kodi/addons/raiplay/default.nix
@@ -11,7 +11,7 @@
 buildKodiAddon rec {
   pname = "raiplay";
   namespace = "plugin.video.raitv";
-  version = "4.1.2";
+  version = "4.6.0";
 
   propagatedBuildInputs = [
     plugin-cache
@@ -20,7 +20,7 @@ buildKodiAddon rec {
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    sha256 = "sha256-9aR1kkl+0+nhP0bOTnaKCgSfuPvJzX5TWHU0WJZIvSM=";
+    sha256 = "sha256-WJDk2Ck5+AvbxuJ3odu1Gsbe0ByGapHYOpCxek/trFk=";
   };
 
   passthru = {
