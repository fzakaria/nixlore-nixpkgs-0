From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yandex-music: 5.128.0 -> 5.129.0
Date: Sun, 22 Nov 2026 04:43:23 +0000
Message-ID: <591588.patch.4a81181f7618@nixpkgs.nixlore.dev>
In-Reply-To: <591588@nixpkgs.nixlore.dev>
References: <591588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591588/commits/4a81181f761804533caee14c48cc5305ba05d101
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandex-music/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index 249ce99b2e5c..a0e36bfcdfb4 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -10,16 +10,16 @@
   _7zz,
 }:
 let
-  version = "5.128.0";
+  version = "5.129.0";
 
   linuxSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
-    hash = "sha256-NvNajTsw0sxy83ingAq3Cr34rzcVDpaSAJ+Ol9kyI+k=";
+    hash = "sha256-5IyDdmXUwwBWrJhvEgM7KtkKqDfwrLZCudqOF8WVVog=";
   };
 
   darwinSrc = fetchurl {
     url = "https://desktop.app.music.yandex.net/stable/Yandex_Music_universal_${version}.dmg";
-    hash = "sha256-6LLtnh2SHfA1HmQZjeeTupqWcGdoE3hZ9C/uduJeqEw=";
+    hash = "sha256-Pyb+IlnMCkAfDnQShh5b7vK31HEQ2IPFAMfiZmy1mAM=";
   };
 in
 stdenvNoCC.mkDerivation {
