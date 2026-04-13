From: "Jonas Bewig" <jomosoto@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runit: 2.2.0 -> 2.3.1
Date: Mon, 13 Apr 2026 21:30:33 +0000
Message-ID: <509740.patch.0f31c714ad56@nixpkgs.nixlore.dev>
In-Reply-To: <509740@nixpkgs.nixlore.dev>
References: <509740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509740/commits/0f31c714ad56b5b4067719d7e250440c68e72eb3
X-GitHub-Login: Jomosoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/runit/package.nix b/pkgs/by-name/ru/runit/package.nix
index 7975e253be52..b9523760a021 100644
--- a/pkgs/by-name/ru/runit/package.nix
+++ b/pkgs/by-name/ru/runit/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "runit";
-  version = "2.2.0";
+  version = "2.3.1";
 
   src = fetchurl {
     url = "https://smarden.org/runit/${pname}-${version}.tar.gz";
-    sha256 = "sha256-le9NKGi5eMcXn+R5AeXFeOEc8nPSkr1iCL06fMsCkpA=";
+    sha256 = "sha256-Y08jyMTR1EAEO+D+ko3fkEYmKJ6Xv+fFgm6TqvLMb+k=";
   };
 
   patches = [
