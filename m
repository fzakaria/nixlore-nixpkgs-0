From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astyle: 3.6.28 -> 3.6.29
Date: Wed, 02 Dec 2026 08:53:25 +0000
Message-ID: <596506.patch.fa73dbbe360b@nixpkgs.nixlore.dev>
In-Reply-To: <596506@nixpkgs.nixlore.dev>
References: <596506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596506/commits/fa73dbbe360bed52a955b0603210da444f827549
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astyle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astyle/package.nix b/pkgs/by-name/as/astyle/package.nix
index bdfda5e8b84c..2b67ddc95370 100644
--- a/pkgs/by-name/as/astyle/package.nix
+++ b/pkgs/by-name/as/astyle/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "astyle";
-  version = "3.6.28";
+  version = "3.6.29";
 
   src = fetchurl {
     url = "mirror://sourceforge/astyle/astyle-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-gWu9HjxBsNxgauEP3VSSJTAw/FUGkD1h81db/5F4t9Q=";
+    hash = "sha256-czCxJ3qvRsr+DffTvwbCpak63K6dtNw/l8nAyXUZMK4=";
   };
 
   nativeBuildInputs = [ cmake ];
