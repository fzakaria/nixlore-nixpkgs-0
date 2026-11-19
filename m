From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-art-manager: 3.23.2 -> 3.31.0
Date: Thu, 19 Nov 2026 09:14:25 +0000
Message-ID: <590291.patch.8c3c39ea578b@nixpkgs.nixlore.dev>
In-Reply-To: <590291@nixpkgs.nixlore.dev>
References: <590291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590291/commits/8c3c39ea578b1e5f642b7d967b13898d89a74d41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-art-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index 290762e2c56f..64afec53b017 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -6,10 +6,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "steam-art-manager";
-  version = "3.23.2";
+  version = "3.31.0";
   src = fetchurl {
     url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${finalAttrs.version}/steam-art-manager.AppImage";
-    hash = "sha256-pu++TG4GwniZYl2SOGjVzRmrQQfJRgwZkfznmX5j/Hg=";
+    hash = "sha256-30hBqHgMVELi42CuS2kzL2w9O/J1CrDMeu5ajEKUaVo=";
   };
 
   extraInstallCommands = ''
