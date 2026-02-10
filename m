From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commonsBcel: 6.10.0 -> 6.11.0
Date: Tue, 10 Feb 2026 00:59:10 +0000
Message-ID: <488911.patch.a94797526a4f@nixpkgs.nixlore.dev>
In-Reply-To: <488911@nixpkgs.nixlore.dev>
References: <488911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488911/commits/a94797526a4f45251d66aeb5877e785362139200
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commonsBcel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commonsBcel/package.nix b/pkgs/by-name/co/commonsBcel/package.nix
index 9e6fae6adf90..f0feefa4459b 100644
--- a/pkgs/by-name/co/commonsBcel/package.nix
+++ b/pkgs/by-name/co/commonsBcel/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.10.0";
+  version = "6.11.0";
   pname = "commons-bcel";
 
   src = fetchurl {
     url = "mirror://apache/commons/bcel/binaries/bcel-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-RRVXxPtwbT9AX92T60uDJpFWF6DiotcG1KvKrlFfEWU=";
+    hash = "sha256-tLR5d8D+w4Gd7qeGLx3Zy+oNQLH0bKYZOe7GZ3qJYs4=";
   };
 
   installPhase = ''
