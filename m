From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ts: 1.0.3 -> 1.0.4
Date: Wed, 01 Jul 2026 00:32:59 +0000
Message-ID: <537245.patch.bcbda113448e@nixpkgs.nixlore.dev>
In-Reply-To: <537245@nixpkgs.nixlore.dev>
References: <537245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537245/commits/bcbda113448ec428ec7b35ac18e1451c804da273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/ts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/ts/package.nix b/pkgs/by-name/ts/ts/package.nix
index 07d4da642b6f..f116b4994f3d 100644
--- a/pkgs/by-name/ts/ts/package.nix
+++ b/pkgs/by-name/ts/ts/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ts";
-  version = "1.0.3";
+  version = "1.0.4";
 
   installPhase = ''make install "PREFIX=$out"'';
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://viric.name/~viric/soft/ts/ts-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-+oMzEVQ9xTW2DLerg8ZKte4xEo26qqE93jQZhOVCtCg=";
+    sha256 = "sha256-sas9tS3KNq82mReLjQ6TajAQf41chql0FjxYCCOwF5A=";
   };
 
   meta = {
