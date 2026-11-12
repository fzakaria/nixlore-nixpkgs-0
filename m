From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amrnb: fix fetchurl and update homepage
Date: Thu, 12 Nov 2026 11:34:19 +0000
Message-ID: <587146.patch.7985cba8685f@nixpkgs.nixlore.dev>
In-Reply-To: <587146@nixpkgs.nixlore.dev>
References: <587146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587146/commits/7985cba8685f31c12659760c228a3b703bba201a
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amrnb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amrnb/package.nix b/pkgs/by-name/am/amrnb/package.nix
index 0ebd741fdc9a..039a97bd797a 100644
--- a/pkgs/by-name/am/amrnb/package.nix
+++ b/pkgs/by-name/am/amrnb/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   };
 
   src = fetchurl {
-    url = "http://www.penguin.cz/~utx/ftp/amr/amrnb-11.0.0.0.tar.bz2";
+    url = "https://web.archive.org/web/http://www.penguin.cz/~utx/ftp/amr/amrnb-11.0.0.0.tar.bz2";
     sha256 = "1qgiw02n2a6r32pimnd97v2jkvnw449xrqmaxiivjy2jcr5h141q";
   };
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://www.penguin.cz/~utx/amr";
+    homepage = "https://www.3gpp.org/";
     description = "AMR Narrow-Band Codec";
     # The wrapper code is free, but not the libraries from 3gpp.
     # It's a source code reference implementation with patents and licenses on
