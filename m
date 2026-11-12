From: "arcayr" <git@arcayr.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: 2.4.69 -> 2.4.71
Date: Thu, 12 Nov 2026 12:14:07 +0000
Message-ID: <587162.patch.5ba1bb0676f2@nixpkgs.nixlore.dev>
In-Reply-To: <587162@nixpkgs.nixlore.dev>
References: <587162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587162/commits/5ba1bb0676f215ad765bd567c740c3711a0c51a6
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolves #587139.
---
 pkgs/by-name/ap/apacheHttpd_2_4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apacheHttpd_2_4/package.nix b/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
index e449ce70cf56..d509d28ca81e 100644
--- a/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
+++ b/pkgs/by-name/ap/apacheHttpd_2_4/package.nix
@@ -41,11 +41,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
-  version = "2.4.69";
+  version = "2.4.71";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    hash = "sha256-xebrxm40m4fX/GkWrnzCqAjtNIAD3hNM+enYnT4sxz0=";
+    hash = "sha256-K8XaWjPCRzQd4IJxfU68tctJ6Lc6Bbf9331dbcL43mI=";
   };
 
   patches = [
