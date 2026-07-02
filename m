From: "EKHH" <90589480+EKHH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: update obselete .desktop filename
Date: Thu, 02 Jul 2026 02:48:54 +0000
Message-ID: <537641.patch.dbaaf8c948c1@nixpkgs.nixlore.dev>
In-Reply-To: <537641@nixpkgs.nixlore.dev>
References: <537641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537641/commits/dbaaf8c948c12f6e8a0447e566d84b0703c29c80
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed `torbrowser` to `tor-browser`.
---
 pkgs/by-name/to/tor-browser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 219bfebbb427..c0bd0e6adf48 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -167,7 +167,7 @@ stdenv.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = "torbrowser";
+      name = "tor-browser";
       exec = "tor-browser %U";
       icon = "tor-browser";
       desktopName = "Tor Browser";
