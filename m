From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.swipe-navigation: 1.16.1 -> 1.16.3
Date: Wed, 11 Nov 2026 14:41:11 +0000
Message-ID: <586753.patch.d45f9180f5e0@nixpkgs.nixlore.dev>
In-Reply-To: <586753@nixpkgs.nixlore.dev>
References: <586753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586753/commits/d45f9180f5e07a4d36b7aa9120547bdf994375c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/swipe-navigation/package.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix
index 6d6892f6f639..f9376fa9595f 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/swipe-navigation/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "swipe-navigation";
-  version = "1.16.1";
+  version = "1.16.3";
 
   src = fetchFromGitHub {
     owner = "zanna-37";
     repo = "hass-swipe-navigation";
     tag = "v${version}";
-    hash = "sha256-6EMpxiug6YNDjekqyXMIv12Eg4iW42rOR2InNGzGmQU=";
+    hash = "sha256-RhIlwjkjfHh6NiP+NzJGLELRY/ixQzowW8c/8vXm2Dc=";
   };
 
-  npmDepsHash = "sha256-cySnkW+UOFSbQtsvx4av7UqVxHH0AEb0LzbFQOIvBME=";
+  npmDepsHash = "sha256-Oua1T/Ug/4g8dzVpow7WBbOUqqQIz2sA8dxlN5VPYc8=";
 
   buildPhase = ''
     runHook preBuild
