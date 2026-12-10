From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: 2.4.71 -> 2.4.72
Date: Thu, 10 Dec 2026 12:50:56 +0000
Message-ID: <600336.patch.fafc67d473ca@nixpkgs.nixlore.dev>
In-Reply-To: <600336@nixpkgs.nixlore.dev>
References: <600336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600336/commits/fafc67d473caa6dee36777cce7a01b5d2ace50db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbb5993ee4c3aa9931035fb99265ec8990e5217c)
---
 pkgs/servers/http/apache-httpd/2.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 40b7fd9b5394..75f4244ad7ed 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
-  version = "2.4.71";
+  version = "2.4.72";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    hash = "sha256-K8XaWjPCRzQd4IJxfU68tctJ6Lc6Bbf9331dbcL43mI=";
+    hash = "sha256-2h9q++gqj0QloLGZDH+vH43AQy4S7VQGgMbZBU7DcFE=";
   };
 
   patches = [
