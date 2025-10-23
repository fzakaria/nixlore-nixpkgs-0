From: "Jonas Franke" <jofr1@uni-bremen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluej: fix desktop executable name
Date: Thu, 23 Oct 2025 08:47:29 +0000
Message-ID: <454825.patch.f929fa921dd2@nixpkgs.nixlore.dev>
In-Reply-To: <454825@nixpkgs.nixlore.dev>
References: <454825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454825/commits/f929fa921dd252cb1e23d128378f57c8203dcb62
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index b5fa9f683711..925c1508555e 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     (makeDesktopItem {
       name = "BlueJ";
       desktopName = "BlueJ";
-      exec = "BlueJ";
+      exec = "bluej";
       icon = "bluej";
       comment = "A simple powerful Java IDE";
       categories = [
