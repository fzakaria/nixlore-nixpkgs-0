From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-lua: 5.0.17 -> 5.0.18
Date: Mon, 07 Sep 2026 02:10:59 +0000
Message-ID: <560743.patch.6817fd28f865@nixpkgs.nixlore.dev>
In-Reply-To: <560743@nixpkgs.nixlore.dev>
References: <560743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560743/commits/6817fd28f865547f26045cb8d8876d8813dbc2c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-lua/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-lua/package.nix b/pkgs/by-name/fc/fcitx5-lua/package.nix
index 4be767a17220..9926feebc993 100644
--- a/pkgs/by-name/fc/fcitx5-lua/package.nix
+++ b/pkgs/by-name/fc/fcitx5-lua/package.nix
@@ -16,7 +16,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-lua";
-  version = "5.0.17";
+  version = "5.0.18";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fcitx";
     repo = "fcitx5-lua";
     tag = finalAttrs.version;
-    hash = "sha256-uEWa1wprWT8vDSHKXHUHEmXBtNHgj94hFuKvBm5GXqc=";
+    hash = "sha256-YelfFE9RNQbsZm81TauleQxyiR3qOquLRHpQa9kyqEU=";
   };
 
   nativeBuildInputs = [
