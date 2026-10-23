From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsrs2: update src.url and meta.homepage
Date: Fri, 23 Oct 2026 13:32:48 +0000
Message-ID: <577863.patch.9db40588f37b@nixpkgs.nixlore.dev>
In-Reply-To: <577863@nixpkgs.nixlore.dev>
References: <577863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577863/commits/9db40588f37b8f978e7c03bccd06b63b87d207d2
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #565384.
---
 pkgs/by-name/li/libsrs2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libsrs2/package.nix b/pkgs/by-name/li/libsrs2/package.nix
index b498601ab247..979df942dadc 100644
--- a/pkgs/by-name/li/libsrs2/package.nix
+++ b/pkgs/by-name/li/libsrs2/package.nix
@@ -9,8 +9,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.18";
 
   src = fetchurl {
-    url = "https://www.libsrs2.org/srs/libsrs2-${finalAttrs.version}.tar.gz";
-    sha256 = "9d1191b705d7587a5886736899001d04168392bbb6ed6345a057ade50943a492";
+    url = "https://www.libsrs2.net/srs/libsrs2-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-nRGRtwXXWHpYhnNomQAdBBaDkru27WNFoFet5QlDpJI=";
   };
 
   meta = {
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2
       bsd3
     ];
-    homepage = "https://www.libsrs2.org/";
+    homepage = "https://www.libsrs2.net/";
     platforms = lib.platforms.linux;
   };
 })
