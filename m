From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-strongswan: 1.6.2 -> 1.6.3
Date: Tue, 21 Oct 2025 00:32:45 +0000
Message-ID: <454034.patch.75bc0c4ff5ca@nixpkgs.nixlore.dev>
In-Reply-To: <454034@nixpkgs.nixlore.dev>
References: <454034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454034/commits/75bc0c4ff5cad250aabaf0fddb303f764372381a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-strongswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-strongswan/package.nix b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
index 5d0b6ae110e8..03963bf972ab 100644
--- a/pkgs/by-name/ne/networkmanager-strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "NetworkManager-strongswan";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchurl {
     url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-jL8kf63MsCbTTvYn1M7YbpUOMXPl2h/ZY7Rpz2rAr34=";
+    sha256 = "sha256-lvqvOKx1SrIqDcTfQxxFy3RyMGZtZvgdEglXUOLBnZo=";
   };
 
   nativeBuildInputs = [
