From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 9.5.0 -> 9.5.1
Date: Tue, 29 Jul 2025 16:41:03 +0000
Message-ID: <429405.patch.d38cf027dcfb@nixpkgs.nixlore.dev>
In-Reply-To: <429405@nixpkgs.nixlore.dev>
References: <429405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429405/commits/d38cf027dcfb490e0673a72ad14449f44c0a47ed
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index de2f850afae9..609616167dc1 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -42,14 +42,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "9.5.0";
+  version = "9.5.1";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/limine-bootloader/limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-SWJ5e6/q92UyC0ea8yJAYcFNr5LreJ2qFY7hcunovEM=";
+    hash = "sha256-UgY8S+XGlSnO1k98JWBfSN0/IY3LANVFgJwI1kdPAcU=";
   };
 
   enableParallelBuilding = true;
