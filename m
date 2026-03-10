From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mfcl8690cdwcupswrapper: 1.4.0-0 -> 1.5.0-3
Date: Tue, 10 Mar 2026 04:38:44 +0000
Message-ID: <498450.patch.a9aabd6f6660@nixpkgs.nixlore.dev>
In-Reply-To: <498450@nixpkgs.nixlore.dev>
References: <498450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498450/commits/a9aabd6f6660a582305643168217e24b5b8348d3
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
index f18bec338f8a..932d22569e0c 100644
--- a/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
+++ b/pkgs/by-name/mf/mfcl8690cdwcupswrapper/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "mfcl8690cdwcupswrapper";
-  version = "1.4.0-0";
+  version = "1.5.0-3";
 
   src = fetchurl {
-    url = "http://download.brother.com/welcome/dlf103250/${pname}-${version}.i386.deb";
-    sha256 = "1bl9r8mmj4vnanwpfjqgq3c9lf2v46wp5k6r2n9iqprf7ldd1kb2";
+    url = "https://download.brother.com/welcome/dlf103250/mfcl8690cdwcupswrapper-${version}.i386.deb";
+    hash = "sha256-CREQRr4nhw1pD+8AfD5p/EHpx3R6vQIO8h6VtnHxXls=";
   };
 
   nativeBuildInputs = [
@@ -56,9 +56,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Brother MFC-L8690CDW CUPS wrapper driver";
-    homepage = "http://www.brother.com/";
+    homepage = "https://www.brother.com/";
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      nick-linux
+    ];
   };
 }
