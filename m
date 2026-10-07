From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monetdb: 11.55.7 -> 11.55.9
Date: Wed, 07 Oct 2026 03:17:43 +0000
Message-ID: <571164.patch.9d80a4b70cdc@nixpkgs.nixlore.dev>
In-Reply-To: <571164@nixpkgs.nixlore.dev>
References: <571164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571164/commits/9d80a4b70cdc0473ba94d583292e5d41817f016b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monetdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monetdb/package.nix b/pkgs/by-name/mo/monetdb/package.nix
index c0d29b940050..1eb4b00e1121 100644
--- a/pkgs/by-name/mo/monetdb/package.nix
+++ b/pkgs/by-name/mo/monetdb/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monetdb";
-  version = "11.55.7";
+  version = "11.55.9";
 
   src = fetchurl {
     url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-UzBCkjtqGdUaTtWjH+Pn2ci8FWuh+I+aX+kwUFnKzf0=";
+    hash = "sha256-lfWu7p88twrEYsp8XudOfAGjWn3eacFQH13bgLnYpGg=";
   };
 
   nativeBuildInputs = [
