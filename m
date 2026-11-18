From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astyle: 3.6.24 -> 3.6.26
Date: Wed, 18 Nov 2026 09:03:27 +0000
Message-ID: <589827.patch.5da681e23ad6@nixpkgs.nixlore.dev>
In-Reply-To: <589827@nixpkgs.nixlore.dev>
References: <589827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589827/commits/5da681e23ad6f126ca4438f3946236fc29e978a8
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index e00d48dd9981..1fd8d6656c25 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.24";
+  version = "3.6.26";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-lyA0sDbjh94jY5t5agaCbXiiyGRr40VLYOSK8TjpAzY=";
+    hash = "sha256-PwVDKXwkpdU7W3RH5+9nSAS0HGcXG4t+uz48TSA+MLc=";
   };
 
   nativeBuildInputs = [ cmake ];
