From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.mini-media-player: 1.16.12 -> 1.17.0
Date: Thu, 26 Nov 2026 19:27:09 +0000
Message-ID: <593778.patch.cbb7036c9d52@nixpkgs.nixlore.dev>
In-Reply-To: <593778@nixpkgs.nixlore.dev>
References: <593778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593778/commits/cbb7036c9d52646a0565a0a8481a809db2f779c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/mini-media-player/package.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
index 1b530d91e23c..661fa0d751b9 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "mini-media-player";
-  version = "1.16.12";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "kalkih";
     repo = "mini-media-player";
     rev = "v${version}";
-    hash = "sha256-hLQ8MHzBmvxqqgI18qmSePUOZBznCYg9cpHr/YcDHts=";
+    hash = "sha256-i/yByoddjsUakZA8OWdnyqutAHWh3NUQuch8g8DdMJs=";
   };
 
-  npmDepsHash = "sha256-gGOvBSHzBSl7eUpjuoddzZATL4GBluvbfxc8vjiZZgo=";
+  npmDepsHash = "sha256-rygqKl7WklXMKwkwLyeozGTg0od3uZq/xV/vzzBNfOM=";
 
   installPhase = ''
     runHook preInstall
