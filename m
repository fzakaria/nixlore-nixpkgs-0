From: "Jonas DOREL" <20277513+jdorel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update SHA256 checksum for mfcl8690cdwcupswrapper
Date: Wed, 01 Apr 2026 05:37:41 +0000
Message-ID: <505556.patch.66f2d1348194@nixpkgs.nixlore.dev>
In-Reply-To: <505556@nixpkgs.nixlore.dev>
References: <505556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505556/commits/66f2d13481940bbc3ff8adf192ee726ae7b193ed
X-GitHub-Login: jdorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
index 1a1b43b94671..6b3c233474bf 100644
--- a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
-    sha256 = "1bl9r8mmj4vnanwpfjqgq3c9lf2v46wp5k6r2n9iqprf7ldd1kb2";
+    sha256 = "09111046be27870d690fef007c3e69fc41e9c7747abd020ef21e95b671f15e5b";
   };
 
   nativeBuildInputs = [
