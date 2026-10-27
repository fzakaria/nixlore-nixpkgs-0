From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.arteplussept: 2.0.1 -> 2.1.0
Date: Tue, 27 Oct 2026 05:42:09 +0000
Message-ID: <579540.patch.d5169dd40abc@nixpkgs.nixlore.dev>
In-Reply-To: <579540@nixpkgs.nixlore.dev>
References: <579540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579540/commits/d5169dd40abc368fd80ebc5780cfc194aa834fc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/arteplussept/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/arteplussept/default.nix b/pkgs/applications/video/kodi/addons/arteplussept/default.nix
index 9a807383e71a..037f1002e039 100644
--- a/pkgs/applications/video/kodi/addons/arteplussept/default.nix
+++ b/pkgs/applications/video/kodi/addons/arteplussept/default.nix
@@ -12,11 +12,11 @@
 buildKodiAddon rec {
   pname = "arteplussept";
   namespace = "plugin.video.arteplussept";
-  version = "2.0.1";
+  version = "2.1.0";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/${lib.toLower rel}/${namespace}/${namespace}-${version}.zip";
-    hash = "sha256-gXILzHuenRgEapkVYhcL0TVKkoWup7pTdaICLJikkro=";
+    hash = "sha256-YURX/fJ4fjDNFv4NN0lf2xVFvI4zH6V0yeqnWEVvMhE=";
   };
 
   propagatedBuildInputs = [
