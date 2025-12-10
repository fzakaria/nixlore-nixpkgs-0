From: "f0ld" <me@f0ld.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway-wallet: 5.22.4 -> 5.23.7 Updated URL format to match new release naming convention.
Date: Wed, 10 Dec 2025 16:50:55 +0000
Message-ID: <469644.patch.b9899f9f4ec5@nixpkgs.nixlore.dev>
In-Reply-To: <469644@nixpkgs.nixlore.dev>
References: <469644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469644/commits/b9899f9f4ec51a5651352ab92d45016dfd47413d
X-GitHub-Login: f0ldspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway-wallet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway-wallet/package.nix b/pkgs/by-name/ra/railway-wallet/package.nix
index d49aaec2096a..b4b9fcafcda3 100644
--- a/pkgs/by-name/ra/railway-wallet/package.nix
+++ b/pkgs/by-name/ra/railway-wallet/package.nix
@@ -5,11 +5,11 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "railway-wallet";
-  version = "5.22.4";
+  version = "5.23.7";
 
   src = fetchurl {
-    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-v${version}-linux-x86_64.AppImage";
-    hash = "sha256-ikVDbUQOAx1626qtmzObu5Uzppz/PZPTPB4/LWoWZmI=";
+    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway.linux.x86_64.AppImage";
+    hash = "sha256-SdSb5RxvaZJ97cDnWRczXRAGSNSgd9EaN2kZjAg3/dM=";
   };
 
   meta = {
