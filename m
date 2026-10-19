From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine-full: 12.9.3 -> 12.9.4
Date: Mon, 19 Oct 2026 20:24:23 +0000
Message-ID: <576107.patch.043ac0258042@nixpkgs.nixlore.dev>
In-Reply-To: <576107@nixpkgs.nixlore.dev>
References: <576107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576107/commits/043ac025804240a5c80074117e617b7f7a6b2258
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 43a5bccf7e8c..db48364b11f2 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.9.3";
+  version = "12.9.4";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-soucn2FPQlLK55WA1su8CfTXZKVB7AHVhrXDheN3bJk=";
+    hash = "sha256-T3X/yo4RoQMOQ+K5q4L6waD4mF4cQNQp/qn9KXJpNEc=";
   };
 
   enableParallelBuilding = true;
