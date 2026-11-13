From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.rtl8189fs: 2025-09-26 -> 2026-09-11
Date: Fri, 13 Nov 2026 18:21:04 +0000
Message-ID: <587792.patch.28daa8088049@nixpkgs.nixlore.dev>
In-Reply-To: <587792@nixpkgs.nixlore.dev>
References: <587792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587792/commits/28daa80880497b9c3e36ada5f88662f7f1bdeb68
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compatibility with linux 6.12
---
 pkgs/os-specific/linux/rtl8189fs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189fs/default.nix b/pkgs/os-specific/linux/rtl8189fs/default.nix
index 76ab17ac0365..e6e161e09a88 100644
--- a/pkgs/os-specific/linux/rtl8189fs/default.nix
+++ b/pkgs/os-specific/linux/rtl8189fs/default.nix
@@ -9,13 +9,13 @@
 rtl8189es.overrideAttrs (drv: rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "rtl8189fs";
-  version = "2025-09-26";
+  version = "0-unstable-2026-09-11";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "876e627a5b6a8021700391b4249a4a31edfebe5c";
-    hash = "sha256-3v40I09TDGWdpllS3WfshPkXbT5Q2pWMTalHLUlU3lU=";
+    rev = "13bbdbc750bfaa37ff47dff063edcc857fad0584";
+    hash = "sha256-la8g/5mCkAMiwmfX63ZhrGa+TAmWeAnbICARaDLurLY=";
   };
 
   meta = {
