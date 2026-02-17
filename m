From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deconz: 2.31.2 -> 2.32.5
Date: Tue, 17 Feb 2026 00:48:54 +0000
Message-ID: <491223.patch.530595c61818@nixpkgs.nixlore.dev>
In-Reply-To: <491223@nixpkgs.nixlore.dev>
References: <491223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491223/commits/530595c6181860c16630ba24666fccbc7a8961cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deconz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/deconz/package.nix b/pkgs/by-name/de/deconz/package.nix
index e50f106b63a2..435140d8cf32 100644
--- a/pkgs/by-name/de/deconz/package.nix
+++ b/pkgs/by-name/de/deconz/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "deconz";
-  version = "2.31.2";
+  version = "2.32.5";
 
   src = fetchurl {
     url = "https://deconz.dresden-elektronik.de/ubuntu/beta/deconz-${version}-qt5.deb";
-    sha256 = "sha256-FiZFi7nRVn4i4KEAFc0P+5MPNw/DzBTds06jXvC7qGg=";
+    sha256 = "sha256-57HS7x76qLBfBGuYu8gEXqVTLldLz/ixg4fE6+LnIzI=";
   };
 
   nativeBuildInputs = [
