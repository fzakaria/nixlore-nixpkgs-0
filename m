From: "theeasternfurry" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] canon-capt: update repo with new revision
Date: Sun, 14 Jun 2026 14:50:27 +0000
Message-ID: <531675.patch.f0bbd62f2c90@nixpkgs.nixlore.dev>
In-Reply-To: <531675@nixpkgs.nixlore.dev>
References: <531675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531675/commits/f0bbd62f2c9060ef9fdfd0da22b6838c84a2696b
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canon-capt/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/canon-capt/package.nix b/pkgs/by-name/ca/canon-capt/package.nix
index 52219a33e7f8..8f0abdb54ca1 100644
--- a/pkgs/by-name/ca/canon-capt/package.nix
+++ b/pkgs/by-name/ca/canon-capt/package.nix
@@ -8,17 +8,17 @@
 }:
 
 let
-  version = "0.1.4.2-GxB";
+  version = "2016-06-14";
 in
 stdenv.mkDerivation {
   pname = "canon-capt";
   inherit version;
 
   src = fetchFromGitHub {
-    owner = "mounaiban";
+    owner = "ValdikSS";
     repo = "captdriver";
-    rev = "8ecc3cde1ae9a20dcb015994bb0fea0dbefa2b83";
-    hash = "sha256-FslofWZNmF7G9+lmw1JehRBYZIAXcg6Dmv9xJ/c4Evo=";
+    rev = "892f320c019974a5b737e000fcc2c8582264a131";
+    hash = "sha256-CcLGIhJ8HU0eu2MdA8ssT1EQsNLQicpItmyoClJHW3g=";
   };
 
   nativeBuildInputs = [
@@ -57,6 +57,7 @@ stdenv.mkDerivation {
     mkdir -p $out/share/cups/model/canon
     install -D -m 644 ./ppd/CanonLBP-2900-3000.ppd $out/share/cups/model/canon/CanonLBP-2900-3000.ppd
     install -D -m 644 ./ppd/CanonLBP-3010-3018-3050.ppd $out/share/cups/model/canon/CanonLBP-3010-3018-3050.ppd
+    install -D -m 644 ./ppd/CanonLBP-6000.ppd $out/share/cups/model/canon/CanonLBP-6000.ppd
 
     runHook postInstall
   '';
