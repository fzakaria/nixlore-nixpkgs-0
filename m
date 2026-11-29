From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmikmod: 3.3.16 -> 3.3.17
Date: Sun, 29 Nov 2026 15:42:41 +0000
Message-ID: <595088.patch.a1f00477df9c@nixpkgs.nixlore.dev>
In-Reply-To: <595088@nixpkgs.nixlore.dev>
References: <595088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595088/commits/a1f00477df9c82a1254d8e45b9185be3c71a1c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmikmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index 83c8745efeea..a184e02c8386 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmikmod";
-  version = "3.3.16";
+  version = "3.3.17";
 
   src = fetchurl {
     url = "mirror://sourceforge/mikmod/libmikmod-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-eyTkFGiw3+f64RBK5qDXxS4Epl4YUbJoxwdOTQZoWlM=";
+    sha256 = "sha256-W8E5NO6nJtao1klN3OdrWlagOIwUObxIuFfjhLFkcms=";
   };
 
   buildInputs = [ texinfo ] ++ optional stdenv.hostPlatform.isLinux alsa-lib;
