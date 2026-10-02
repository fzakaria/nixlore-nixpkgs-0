From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: 2.4.68 -> 2.4.69
Date: Fri, 02 Oct 2026 00:20:19 +0000
Message-ID: <569246.patch.9a7bacd455f8@nixpkgs.nixlore.dev>
In-Reply-To: <569246@nixpkgs.nixlore.dev>
References: <569246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569246/commits/9a7bacd455f80527ab384a183d0b5e4a37f5f129
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-httpd/2.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 43f3cd60b7e7..0579881d2421 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -38,11 +38,11 @@
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
-  version = "2.4.68";
+  version = "2.4.69";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    hash = "sha256-aMdNTfOMJr7U372487rx61MvOHI1e+zBu6XRNva2PAY=";
+    hash = "sha256-xebrxm40m4fX/GkWrnzCqAjtNIAD3hNM+enYnT4sxz0=";
   };
 
   patches = [
