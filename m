From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: 12.11.2 -> 12.11.3
Date: Sun, 29 Nov 2026 08:38:07 +0000
Message-ID: <594946.patch.c466c49480a1@nixpkgs.nixlore.dev>
In-Reply-To: <594946@nixpkgs.nixlore.dev>
References: <594946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594946/commits/c466c49480a1220a5d6f9ed932bd2e69436583c6
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Limine-Bootloader/Limine/compare/v12.11.2...v12.11.3

Changelog: https://github.com/Limine-Bootloader/Limine/raw/refs/tags/v12.11.3/ChangeLog
---
 pkgs/by-name/li/limine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 80eed311d196..6e1b9bb9c472 100644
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
