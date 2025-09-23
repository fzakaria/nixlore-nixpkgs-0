From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvisio: 0.1.8 -> 0.1.9
Date: Tue, 23 Sep 2025 03:32:25 +0000
Message-ID: <445396.patch.f923df9ae45a@nixpkgs.nixlore.dev>
In-Reply-To: <445396@nixpkgs.nixlore.dev>
References: <445396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445396/commits/f923df9ae45a718a436c830611dd493c77ddede8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvisio/package.nix b/pkgs/by-name/li/libvisio/package.nix
index 9987190dca26..00161c9180c4 100644
--- a/pkgs/by-name/li/libvisio/package.nix
+++ b/pkgs/by-name/li/libvisio/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libvisio";
-  version = "0.1.8";
+  version = "0.1.9";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libvisio/${pname}-${version}.tar.xz";
-    hash = "sha256-tAmP+/TcuecSE/oKzdvZKPJ77TDbLYAjSBOxXVPQQFs=";
+    hash = "sha256-SmHQhtqj9cnbij/Rttv8Kbp1YFeqazzCOHj9SFQ2Kvk=";
   };
 
   strictDeps = true;
