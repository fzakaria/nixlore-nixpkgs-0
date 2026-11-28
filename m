From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-anthy: 5.1.11 -> 5.1.12
Date: Sat, 28 Nov 2026 13:16:26 +0000
Message-ID: <594568.patch.b667a5d0bb71@nixpkgs.nixlore.dev>
In-Reply-To: <594568@nixpkgs.nixlore.dev>
References: <594568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594568/commits/b667a5d0bb71a37eec870b0a9e8f5dd9f85c338f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-anthy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index 919c6870b0d6..52f427643bbb 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-anthy";
-  version = "5.1.11";
+  version = "5.1.12";
 
   src = fetchurl {
     url = "https://download.fcitx-im.org/fcitx5/fcitx5-anthy/${pname}-${version}.tar.zst";
-    hash = "sha256-nlmhUat8OmE/zhN+09vSeKVu+H9ptsHsKVyDWxl381Y=";
+    hash = "sha256-Cqfm39+VlNzUyFql6CtkqznqXAqlPVdsTi9QELkHr48=";
   };
 
   nativeBuildInputs = [
