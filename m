From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-bcel: 6.12.0 -> 6.13.0
Date: Tue, 27 Oct 2026 00:44:33 +0000
Message-ID: <579464.patch.aa0b302d090d@nixpkgs.nixlore.dev>
In-Reply-To: <579464@nixpkgs.nixlore.dev>
References: <579464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579464/commits/aa0b302d090d6fe229c7493f3b41ebe2db6ae83e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-bcel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-bcel/package.nix b/pkgs/by-name/co/commons-bcel/package.nix
index 2ef0592118a3..9859d5fb01b8 100644
--- a/pkgs/by-name/co/commons-bcel/package.nix
+++ b/pkgs/by-name/co/commons-bcel/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.12.0";
+  version = "6.13.0";
   pname = "commons-bcel";
 
   src = fetchurl {
     url = "mirror://apache/commons/bcel/binaries/bcel-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-6dg42j/EwgxIkd416H8P4Pf9abeQUyAjOO4UQCzWl70=";
+    hash = "sha256-YsHxaof4iI63FGueFTVun7mvzRqOb1nrTDbgMgPkOrw=";
   };
 
   installPhase = ''
