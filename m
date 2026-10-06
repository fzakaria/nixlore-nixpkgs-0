From: "Mike Mueller" <mike@subfocal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cgdb: update download URL
Date: Tue, 06 Oct 2026 03:33:00 +0000
Message-ID: <570729.patch.d44bfcfa628e@nixpkgs.nixlore.dev>
In-Reply-To: <570729@nixpkgs.nixlore.dev>
References: <570729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570729/commits/d44bfcfa628ecebcad002c7665733c9f934d2162
X-GitHub-Login: mmueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cgdb is now hosting release artifacts on GitHub. Going forward
cgdb.me will stop working. The SHA256 is unchanged, only the
download URL.
---
 pkgs/by-name/cg/cgdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cg/cgdb/package.nix b/pkgs/by-name/cg/cgdb/package.nix
index 5c811d78afba..fceabe2f177a 100644
--- a/pkgs/by-name/cg/cgdb/package.nix
+++ b/pkgs/by-name/cg/cgdb/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.8.0";
 
   src = fetchurl {
-    url = "https://cgdb.me/files/cgdb-${finalAttrs.version}.tar.gz";
+    url = "https://github.com/cgdb/cgdb/releases/download/v{finalAttrs.version}/cgdb-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-DTi1JNN3JXsQa61thW2K4zBBQOHuJAhTQ+bd8bZYEfE=";
   };
 
