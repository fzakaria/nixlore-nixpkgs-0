From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-strongswan: 1.6.5 -> 1.6.6
Date: Sat, 03 Oct 2026 12:55:04 +0000
Message-ID: <569790.patch.89d2a2abf2db@nixpkgs.nixlore.dev>
In-Reply-To: <569790@nixpkgs.nixlore.dev>
References: <569790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569790/commits/89d2a2abf2db0d781de13dfbbbcb7d33417cbdd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-strongswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-strongswan/package.nix b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
index 5356a0c52696..3d03c964f26b 100644
--- a/pkgs/by-name/ne/networkmanager-strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "NetworkManager-strongswan";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchurl {
     url = "https://download.strongswan.org/NetworkManager/NetworkManager-strongswan-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-OpHK38x8dGFkcLKw+A203BfxAzYrOG7XY0edhQBQG2c=";
+    sha256 = "sha256-b+CVgCYpx0H0T+YkERXcDoa5F8zwXuWccuyEQeZP5Yo=";
   };
 
   nativeBuildInputs = [
