From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnuastro: 0.23 -> 0.24
Date: Thu, 27 Nov 2025 12:38:55 +0000
Message-ID: <465588.patch.139bb540370a@nixpkgs.nixlore.dev>
In-Reply-To: <465588@nixpkgs.nixlore.dev>
References: <465588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465588/commits/139bb540370aad989f9f4e6c7c059702a8aa3c38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuastro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuastro/package.nix b/pkgs/by-name/gn/gnuastro/package.nix
index 09a744d5661f..db5be46f3c32 100644
--- a/pkgs/by-name/gn/gnuastro/package.nix
+++ b/pkgs/by-name/gn/gnuastro/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnuastro";
-  version = "0.23";
+  version = "0.24";
 
   src = fetchurl {
     url = "mirror://gnu/gnuastro/gnuastro-${version}.tar.gz";
-    hash = "sha256-+X53X/tZgcY/it++lY/Ov5FHwT8OfpZAfd398zs/dwI=";
+    hash = "sha256-xOZAHu5dgWGbgtjRimRHhRs24HVBGOv1vfrHoDGU+YE=";
   };
 
   nativeBuildInputs = [ libtool ];
