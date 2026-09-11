From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmikmod: 3.3.13 -> 3.3.16
Date: Fri, 11 Sep 2026 15:34:28 +0000
Message-ID: <562325.patch.e4aded211819@nixpkgs.nixlore.dev>
In-Reply-To: <562325@nixpkgs.nixlore.dev>
References: <562325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562325/commits/e4aded211819e25d1163880ff6c6fecc918a4640
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmikmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index eed21156d237..83c8745efeea 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmikmod";
-  version = "3.3.13";
+  version = "3.3.16";
 
   src = fetchurl {
     url = "mirror://sourceforge/mikmod/libmikmod-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-n8F5n36mqVx8WILemL6F/H0gugpKb8rK4RyMazgrsgc=";
+    sha256 = "sha256-eyTkFGiw3+f64RBK5qDXxS4Epl4YUbJoxwdOTQZoWlM=";
   };
 
   buildInputs = [ texinfo ] ++ optional stdenv.hostPlatform.isLinux alsa-lib;
