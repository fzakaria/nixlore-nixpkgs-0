From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metabase: 0.65.6 -> 0.65.8
Date: Wed, 26 Aug 2026 08:52:27 +0000
Message-ID: <556675.patch.df749570d37d@nixpkgs.nixlore.dev>
In-Reply-To: <556675@nixpkgs.nixlore.dev>
References: <556675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556675/commits/df749570d37d19d6f751f20adfeed2f3bcfed015
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 23202f440066..827502342998 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -12,11 +12,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
-  version = "0.65.6";
+  version = "0.65.8";
 
   src = fetchurl {
     url = "https://downloads.metabase.com/v${finalAttrs.version}/metabase.jar";
-    hash = "sha256-Pyrh3PIL9qDuiUfiQ6j7Rd56K5R30hDt5A6Xqkvctqs=";
+    hash = "sha256-dSIcKvOPniB28h55rfL9tDXcb5hOfZYDupbXxkQDil0=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
