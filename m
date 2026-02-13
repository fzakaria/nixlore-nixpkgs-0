From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-bcel: 6.10.0 -> 6.12.0
Date: Fri, 13 Feb 2026 12:47:48 +0000
Message-ID: <490103.patch.7121628b9557@nixpkgs.nixlore.dev>
In-Reply-To: <490103@nixpkgs.nixlore.dev>
References: <490103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490103/commits/7121628b9557fe5a3c4bb5518535656516310c34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-bcel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-bcel/package.nix b/pkgs/by-name/co/commons-bcel/package.nix
index 9e6fae6adf90..2ef0592118a3 100644
--- a/pkgs/by-name/co/commons-bcel/package.nix
+++ b/pkgs/by-name/co/commons-bcel/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "6.10.0";
+  version = "6.12.0";
   pname = "commons-bcel";
 
   src = fetchurl {
     url = "mirror://apache/commons/bcel/binaries/bcel-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-RRVXxPtwbT9AX92T60uDJpFWF6DiotcG1KvKrlFfEWU=";
+    hash = "sha256-6dg42j/EwgxIkd416H8P4Pf9abeQUyAjOO4UQCzWl70=";
   };
 
   installPhase = ''
