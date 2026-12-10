From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.11.2 -> 12.11.3
Date: Thu, 10 Dec 2026 09:22:49 +0000
Message-ID: <600251.patch.d471fdf03357@nixpkgs.nixlore.dev>
In-Reply-To: <600251@nixpkgs.nixlore.dev>
References: <600251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600251/commits/d471fdf03357189745b33011f5968be41090cbb8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.11.2...v12.11.3

Changelog: https://github.com/Limine-Bootloader/Limine/raw/refs/tags/v12.11.3/ChangeLog

(cherry picked from commit c466c49480a1220a5d6f9ed932bd2e69436583c6)
---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 3bbda6482495..f74dcde2cfa9 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -47,14 +47,14 @@ in
 # as bootloader for various platforms and corresponding binary and helper files.
 stdenv.mkDerivation (finalAttrs: {
   pname = "limine";
-  version = "12.11.2";
+  version = "12.11.3";
 
   # We don't use the Git source but the release tarball, as the source has a
   # `./bootstrap` script performing network access to download resources.
   # Packaging that in Nix is very cumbersome.
   src = fetchurl {
     url = "https://github.com/Limine-Bootloader/Limine/releases/download/v${finalAttrs.version}/limine-${finalAttrs.version}.tar.gz";
-    hash = "sha256-mFNB3sLlHpHlwOqHF6cFtR7SpPaUCRu61Ptkcx1SKq8=";
+    hash = "sha256-zWSgmHy27pGp9mvA0+vSB9COU+XPHGv55yvPuwAzq5c=";
   };
 
   enableParallelBuilding = true;
