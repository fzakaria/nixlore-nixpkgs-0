From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kristall: 0.3 -> 0.4
Date: Fri, 22 May 2026 19:35:32 +0000
Message-ID: <523131.patch.4389f432eb84@nixpkgs.nixlore.dev>
In-Reply-To: <523131@nixpkgs.nixlore.dev>
References: <523131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523131/commits/4389f432eb8407b9a2e1b711d43b279dbd424ce3
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kristall/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/kristall/package.nix b/pkgs/by-name/kr/kristall/package.nix
index 273b7b088f27..66981fb5c045 100644
--- a/pkgs/by-name/kr/kristall/package.nix
+++ b/pkgs/by-name/kr/kristall/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "kristall";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "MasterQ32";
     repo = "kristall";
     rev = "V${version}";
-    sha256 = "07nf7w6ilzs5g6isnvsmhh4qa1zsprgjyf0zy7rhpx4ikkj8c8zq";
+    hash = "sha256-zTO55xTc7hXlqVUVlx921+LalKj/yQwjEgXW2YUdG70=";
   };
 
   postPatch = lib.optionalString stdenv.cc.isClang ''
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     libsForQt5.wrapQtAppsHook
     libsForQt5.qmake
+    libsForQt5.qttools
   ];
 
   buildInputs = [ libsForQt5.qtmultimedia ];
