From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wineasio: add meta.changelog
Date: Wed, 27 Aug 2025 23:05:17 +0000
Message-ID: <437706.patch.50b421cc527e@nixpkgs.nixlore.dev>
In-Reply-To: <437706@nixpkgs.nixlore.dev>
References: <437706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437706/commits/50b421cc527eaf339b7f53f251bdd4814e68f347
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wineasio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wineasio/package.nix b/pkgs/by-name/wi/wineasio/package.nix
index 9d1212dc59dc..a6727bcc8f15 100644
--- a/pkgs/by-name/wi/wineasio/package.nix
+++ b/pkgs/by-name/wi/wineasio/package.nix
@@ -88,6 +88,7 @@ multiStdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/wineasio/wineasio";
+    changelog = "https://github.com/wineasio/wineasio/releases/tag/${src.tag}";
     description = "ASIO to JACK driver for WINE";
     license = with licenses; [
       gpl2
