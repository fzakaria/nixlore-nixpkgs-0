From: "0xferrous" <0xferrous@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: 5.19.4 -> 5.22.3
Date: Sun, 20 Jul 2025 10:38:49 +0000
Message-ID: <426880.patch.6adeab70eac1@nixpkgs.nixlore.dev>
In-Reply-To: <426880@nixpkgs.nixlore.dev>
References: <426880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426880/commits/6adeab70eac18f44de8f13a09ea8ace82aa8b016
X-GitHub-Login: 0xferrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index 2a0c890bd63c..a1718aa4307d 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -5,11 +5,11 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "railway-wallet";
-  version = "5.19.4";
+  version = "5.22.3";
 
   src = fetchurl {
-    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-linux-x86_64.AppImage";
-    hash = "sha256-7Z/1PwmjwbvKsZXncWB60WbGnQVTlSsqcsLy8mN2CI0=";
+    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-v${version}-linux-x86_64.AppImage";
+    hash = "sha256-Y0t4YzzJwIfRYHV3GIETeRfxoRJptQ83RoacP3kdYtc=";
   };
 
   meta = {
