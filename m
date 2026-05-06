From: "Elliot Speck (arcayr)" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache2: 2.4.66 -> 2.4.67
Date: Wed, 06 May 2026 21:51:10 +0000
Message-ID: <517454.patch.62b1c22b646c@nixpkgs.nixlore.dev>
In-Reply-To: <517454@nixpkgs.nixlore.dev>
References: <517454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517454/commits/62b1c22b646cb11d10ba8297916d765badfb9e62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes cve-2026-23918

(cherry picked from commit 5e29ff9df3774f11e022539ebe2867d40acc6475)
---
 pkgs/servers/http/apache-httpd/2.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 762aa9a757dc..fcde3030c82e 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
-  version = "2.4.66";
+  version = "2.4.67";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    hash = "sha256-lNf/K0Ksu4KOhwuinky61I5VinnGI601luQRbvz+olo=";
+    hash = "sha256-Zs0gZjew1cRG+n2r51/gNSXaj7VYVYdsRiiM2IsTaqQ=";
   };
 
   patches = [
