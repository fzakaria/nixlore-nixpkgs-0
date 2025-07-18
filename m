From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: 4.36 -> 4.37
Date: Fri, 18 Jul 2025 22:17:51 +0000
Message-ID: <426505.patch.de9a9e020556@nixpkgs.nixlore.dev>
In-Reply-To: <426505@nixpkgs.nixlore.dev>
References: <426505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426505/commits/de9a9e020556af2ec64cea2945b89da5daf23988
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://groups.google.com/a/mozilla.org/g/dev-tech-crypto/c/tA3pkONXpLs
(cherry picked from commit 29ad6893b76646d72226842fca1581c89811beeb)
---
 pkgs/by-name/ns/nspr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 236cdff3d954..fc364175c32e 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "nspr";
-  version = "4.36";
+  version = "4.37";
 
   src = fetchurl {
     url = "mirror://mozilla/nspr/releases/v${version}/src/nspr-${version}.tar.gz";
-    hash = "sha256-Vd7DF/FAHNLl26hE00C5MKt1R/gYF5pAArzmLm8caJU=";
+    hash = "sha256-X5NE7Q4xhVvTj4izPJ2auU9wzlR+8yE+SI0VIPYYQPo=";
   };
 
   patches = [
