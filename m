From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzdb: 3.4.1 -> 3.5.0
Date: Thu, 18 Dec 2025 14:17:57 +0000
Message-ID: <472038.patch.b8ac382f5ae7@nixpkgs.nixlore.dev>
In-Reply-To: <472038@nixpkgs.nixlore.dev>
References: <472038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472038/commits/b8ac382f5ae7532135f36311536920b8f1a3ae2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzdb/package.nix b/pkgs/by-name/li/libzdb/package.nix
index 8238ba41117d..dd15cb7dc739 100644
--- a/pkgs/by-name/li/libzdb/package.nix
+++ b/pkgs/by-name/li/libzdb/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.4.1";
+  version = "3.5.0";
   pname = "libzdb";
 
   src = fetchurl {
     url = "https://www.tildeslash.com/libzdb/dist/libzdb-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-W0Yz/CoWiA93YZf0BF9i7421Bi9jAw+iIQEdS4XXNss=";
+    hash = "sha256-kMeb8jsMj8tlQ2NIRNF8CUoko2DJ1j3fbvw3QevsMsU=";
   };
 
   buildInputs = [ sqlite ];
