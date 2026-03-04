From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] libatasmart: use https for sources
Date: Wed, 04 Mar 2026 13:15:43 +0000
Message-ID: <496560.patch.7a5c322f8910@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/7a5c322f89107ab39d106b6b44666be9c417c01c
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/li/libatasmart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libatasmart/package.nix b/pkgs/by-name/li/libatasmart/package.nix
index 010e177b6be9..593f3f9fefd4 100644
--- a/pkgs/by-name/li/libatasmart/package.nix
+++ b/pkgs/by-name/li/libatasmart/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.19";
 
   src = fetchurl {
-    url = "http://0pointer.de/public/libatasmart-${finalAttrs.version}.tar.xz";
+    url = "https://0pointer.de/public/libatasmart-${finalAttrs.version}.tar.xz";
     sha256 = "138gvgdwk6h4ljrjsr09pxk1nrki4b155hqdzyr8mlk3bwsfmw31";
   };
 
