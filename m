From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine-full: 12.9.2 -> 12.9.3
Date: Wed, 07 Oct 2026 09:19:19 +0000
Message-ID: <571229.patch.71dd874ed7e6@nixpkgs.nixlore.dev>
In-Reply-To: <571229@nixpkgs.nixlore.dev>
References: <571229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571229/commits/71dd874ed7e6c6a1a04484ffd115361b004ce062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index ca8834a26e3f..43a5bccf7e8c 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.9.2";
+  version = "12.9.3";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QWv9A2imYES+0AYEFXUjd+EbdRMZChssYvhl9lKlrJ4=";
+    hash = "sha256-soucn2FPQlLK55WA1su8CfTXZKVB7AHVhrXDheN3bJk=";
   };
 
   enableParallelBuilding = true;
