From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyman: 3.16.1 -> 26.3.0
Date: Mon, 23 Nov 2026 06:46:33 +0000
Message-ID: <591989.patch.0a8a31acd2b4@nixpkgs.nixlore.dev>
In-Reply-To: <591989@nixpkgs.nixlore.dev>
References: <591989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591989/commits/0a8a31acd2b4310609be8c40096bb54d869d6d2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyman/darwin.nix | 4 ++--
 pkgs/by-name/pr/proxyman/linux.nix  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proxyman/darwin.nix b/pkgs/by-name/pr/proxyman/darwin.nix
index 8a2ed540f185..857a0532591c 100644
--- a/pkgs/by-name/pr/proxyman/darwin.nix
+++ b/pkgs/by-name/pr/proxyman/darwin.nix
@@ -9,13 +9,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "6.14.0";
+  version = "26.5.1";
   # Keep update tools from treating the wrapper as the source package.
   pos = __curPos;
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/Proxyman/releases/download/${finalAttrs.version}/Proxyman_${finalAttrs.version}.dmg";
-    hash = "sha256-bdIitfbr5Pr0glJcVDMfE/1ehpbRy5/pwXmUz0ivuvo=";
+    hash = "sha256-MaAsGEpECuwRoT2XGjLl/Ziv9isFjKxOZ1aIdFLEtqA=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/pr/proxyman/linux.nix b/pkgs/by-name/pr/proxyman/linux.nix
index fde67e559037..a58bd56d50a1 100644
--- a/pkgs/by-name/pr/proxyman/linux.nix
+++ b/pkgs/by-name/pr/proxyman/linux.nix
@@ -7,11 +7,11 @@
   meta,
 }:
 let
-  version = "3.16.1";
+  version = "26.3.0";
 
   src = fetchurl {
     url = "https://github.com/ProxymanApp/proxyman-windows-linux/releases/download/${version}/Proxyman-${version}.AppImage";
-    hash = "sha256-rykOZVrh3MATFDzwLS7gEj5sMD9udsWAi+68Quqzk0c=";
+    hash = "sha256-l8Iv3tNoWBkpktLQbFUPI5dSwQn25R4yRK1GdRsXz4E=";
   };
 
   appimageContents = appimageTools.extract {
