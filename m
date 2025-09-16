From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherape: 0.9.20 -> 0.9.21
Date: Tue, 16 Sep 2025 17:24:55 +0000
Message-ID: <443514.patch.a8c43472c67e@nixpkgs.nixlore.dev>
In-Reply-To: <443514@nixpkgs.nixlore.dev>
References: <443514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443514/commits/a8c43472c67e31171012d772703e88b56ff93eee
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Guillaume Girol <symphorien+git@xlumurb.eu>
---
 pkgs/by-name/et/etherape/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/et/etherape/package.nix b/pkgs/by-name/et/etherape/package.nix
index a2b044238daa..ee77b6f1e1fb 100644
--- a/pkgs/by-name/et/etherape/package.nix
+++ b/pkgs/by-name/et/etherape/package.nix
@@ -6,7 +6,6 @@
   libtool,
   gtk3,
   libpcap,
-  goocanvas2,
   popt,
   itstool,
   libxml2,
@@ -14,12 +13,14 @@
 
 stdenv.mkDerivation rec {
   pname = "etherape";
-  version = "0.9.20";
+  version = "0.9.21";
   src = fetchurl {
     url = "mirror://sourceforge/etherape/etherape-${version}.tar.gz";
-    sha256 = "sha256-9UsQtWOXB1yYofGS4rMIF+ISWBsJKd0DBOFfqOr1n5Y=";
+    sha256 = "sha256-SckN87uIDTxg36xERMqPxdaLqPNrgg7V+Hc4HJoHF1w=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     itstool
     pkg-config
@@ -29,7 +30,6 @@ stdenv.mkDerivation rec {
     libtool
     gtk3
     libpcap
-    goocanvas2
     popt
   ];
 
