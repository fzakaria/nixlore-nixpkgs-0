From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvisio: 0.1.9 -> 0.1.10
Date: Tue, 23 Sep 2025 03:32:26 +0000
Message-ID: <445396.patch.c72ada6982b8@nixpkgs.nixlore.dev>
In-Reply-To: <445396@nixpkgs.nixlore.dev>
References: <445396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445396/commits/c72ada6982b8153e7c6306da1135a1b649b19846
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvisio/package.nix b/pkgs/by-name/li/libvisio/package.nix
index 00161c9180c4..588c1a214f4a 100644
--- a/pkgs/by-name/li/libvisio/package.nix
+++ b/pkgs/by-name/li/libvisio/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libvisio";
-  version = "0.1.9";
+  version = "0.1.10";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://dev-www.libreoffice.org/src/libvisio/${pname}-${version}.tar.xz";
-    hash = "sha256-SmHQhtqj9cnbij/Rttv8Kbp1YFeqazzCOHj9SFQ2Kvk=";
+    hash = "sha256-np7/dREtTZLZImKtf8JZnCHib4/FulSQDv3IPAUB5HI=";
   };
 
   strictDeps = true;
