From: "polykernel" <81340136+polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] privoxy: 4.0.0 -> 4.1.0
Date: Fri, 17 Apr 2026 15:46:03 +0000
Message-ID: <510950.patch.5c9b20e22922@nixpkgs.nixlore.dev>
In-Reply-To: <510950@nixpkgs.nixlore.dev>
References: <510950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510950/commits/5c9b20e2292240da8093f7efdf839432facd854a
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://www.privoxy.org/sf-download-mirror/Sources/4.1.0%20%28stable%29/announce.txt
---
 pkgs/tools/networking/privoxy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/privoxy/default.nix b/pkgs/tools/networking/privoxy/default.nix
index 646eef378047..a0e3a713c9ac 100644
--- a/pkgs/tools/networking/privoxy/default.nix
+++ b/pkgs/tools/networking/privoxy/default.nix
@@ -6,7 +6,7 @@
   fetchurl,
   autoreconfHook,
   zlib,
-  pcre,
+  pcre2,
   w3m,
   man,
   openssl,
@@ -16,11 +16,11 @@
 stdenv.mkDerivation rec {
 
   pname = "privoxy";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/ijbswa/Sources/${version}%20%28stable%29/${pname}-${version}-stable-src.tar.gz";
-    sha256 = "sha256-wI4roASTBwF7+dimPdKg37lqoM3rNK4Ad3bmPrpiom8=";
+    sha256 = "sha256-I+RoblhIx0y2gMCcKBHwNXc57P5kH5xAcu5COZCSyXs=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     zlib
-    pcre
+    pcre2
     openssl
     brotli
   ];
