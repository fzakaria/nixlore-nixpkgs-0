From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-pinyin-minecraft: 0.1.20260325 -> 0.1.20260507
Date: Sat, 09 May 2026 17:28:02 +0000
Message-ID: <518446.patch.34e56569460e@nixpkgs.nixlore.dev>
In-Reply-To: <518446@nixpkgs.nixlore.dev>
References: <518446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518446/commits/34e56569460eb6af66bf27a405a7113391693b3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix b/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
index 4f5593c330e6..3768e285994b 100644
--- a/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
+++ b/pkgs/by-name/fc/fcitx5-pinyin-minecraft/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fcitx5-pinyin-minecraft";
-  version = "0.1.20260325";
+  version = "0.1.20260507";
 
   src = fetchurl {
     url = "https://github.com/oldherl/fcitx5-pinyin-minecraft/releases/download/${finalAttrs.version}/minecraft-cn.dict";
-    hash = "sha256-FjBqxj7VzzbZZCUIJHTBGoVZRDNvX/qQMPn0uaQHgDU=";
+    hash = "sha256-5/bYexDb3lHuPZ4VpxruR0Aw9eKytfpk+S8mSGYiYEs=";
   };
 
   dontUnpack = true;
