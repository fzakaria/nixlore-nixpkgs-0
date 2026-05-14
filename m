From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cproto: 4.7y -> 4.8
Date: Thu, 14 May 2026 00:45:11 +0000
Message-ID: <519969.patch.7b761eb57400@nixpkgs.nixlore.dev>
In-Reply-To: <519969@nixpkgs.nixlore.dev>
References: <519969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519969/commits/7b761eb5740048334bd964926f85332f033f8455
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cproto/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cproto/package.nix b/pkgs/by-name/cp/cproto/package.nix
index 2c9e3be32dd4..ae5b68d5bf72 100644
--- a/pkgs/by-name/cp/cproto/package.nix
+++ b/pkgs/by-name/cp/cproto/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cproto";
-  version = "4.7y";
+  version = "4.8";
 
   src = fetchurl {
     urls = [
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
       # No version listings and apparently no versioned tarball over http(s).
       "https://invisible-island.net/archives/cproto/cproto-${finalAttrs.version}.tgz"
     ];
-    sha256 = "sha256-C9HYvo/wpMpD+Uf5V1DTT2TtqTyeLKeRAP1gFAt8YzE=";
+    sha256 = "sha256-DMy5NEdoLH/bTwvb++BdUqgnMx4KGaUhXSw8uFrSklg=";
   };
 
   # patch made by Joe Khoobyar copied from gentoo bugs
