From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newt: added mirrors
Date: Thu, 12 Nov 2026 12:34:19 +0000
Message-ID: <587173.patch.dc81738660d0@nixpkgs.nixlore.dev>
In-Reply-To: <587173@nixpkgs.nixlore.dev>
References: <587173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587173/commits/dc81738660d0ecb39673a2dc342a07ee3113e3dc
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newt/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index da6dd8d342d6..ffc4f0e236b2 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -16,7 +16,11 @@ stdenv.mkDerivation rec {
   version = "0.52.24";
 
   src = fetchurl {
-    url = "https://releases.pagure.org/newt/newt-${version}.tar.gz";
+    urls = [
+      "mirror://sourceforge/project/immortalwrt/sources/newt-${version}.tar.gz"
+      "https://ftp2.osuosl.org/pub/blfs/12.3/n/newt-${version}.tar.gz"
+      "https://repository.timesys.com/buildsources/n/newt/newt-${version}/newt-${version}.tar.gz"
+    ];
     sha256 = "sha256-Xe1+Ih+F9kJSHEmxgmyN4ZhFqjcrr11jClF3S1RPvbs=";
   };
 
