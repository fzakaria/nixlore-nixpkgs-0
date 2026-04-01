From: "Jonas DOREL" <20277513+jdorel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Bump version of mfcl8690cdwcupswrapper to 1.5.0-3
Date: Wed, 01 Apr 2026 05:37:40 +0000
Message-ID: <505556.patch.e6ad9ae352e7@nixpkgs.nixlore.dev>
In-Reply-To: <505556@nixpkgs.nixlore.dev>
References: <505556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505556/commits/e6ad9ae352e7a6ece3572c373365cecb9dc6013b
X-GitHub-Login: jdorel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
index f18bec338f8a..1a1b43b94671 100644
--- a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "mfcl8690cdwcupswrapper";
-  version = "1.4.0-0";
+  version = "1.5.0-3";
 
   src = fetchurl {
     url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
