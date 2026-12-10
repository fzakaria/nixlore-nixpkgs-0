From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: 2.4.71 -> 2.4.72
Date: Thu, 10 Dec 2026 12:51:08 +0000
Message-ID: <600337.patch.686482aa5128@nixpkgs.nixlore.dev>
In-Reply-To: <600337@nixpkgs.nixlore.dev>
References: <600337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600337/commits/686482aa5128908843d2212397f09b39dc970e30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cbb5993ee4c3aa9931035fb99265ec8990e5217c)
---
 pkgs/by-name/ap/apacheHttpd_2_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apacheHttpd_2_4/package.nix b/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
index d509d28ca81e..6a316cb677c4 100644
--- a/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
+++ b/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
@@ -41,11 +41,11 @@ in
 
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
