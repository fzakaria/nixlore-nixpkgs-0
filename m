From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apvlv: inline version, remove unused args
Date: Tue, 13 Oct 2026 20:01:12 +0000
Message-ID: <573743.patch.fb0e3c3ed3bc@nixpkgs.nixlore.dev>
In-Reply-To: <573743@nixpkgs.nixlore.dev>
References: <573743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573743/commits/fb0e3c3ed3bc33b9f6cd1dcd3faade6aaacb5fc0
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ap/apvlv/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/apvlv/package.nix b/pkgs/by-name/ap/apvlv/package.nix
index 4b896a6186b7..d01d560c3b4c 100644
--- a/pkgs/by-name/ap/apvlv/package.nix
+++ b/pkgs/by-name/ap/apvlv/package.nix
@@ -5,7 +5,6 @@
   djvulibre,
   fetchFromGitHub,
   fetchpatch,
-  freetype,
   ghostscript,
   harfbuzz,
   installShellFiles,
@@ -13,7 +12,6 @@
   man,
   mupdf,
   pkg-config,
-  poppler,
   qt6,
   qt6Packages,
   stdenv,
@@ -24,13 +22,12 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "apvlv";
 
-  # If you change the version, please also update src.rev accordingly
   version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "naihe2010";
     repo = "apvlv";
-    tag = "v0.7.0-final";
+    tag = "v${finalAttrs.version}-final";
     hash = "sha256-PDqH3nROR16q11dHIkC5+jAiRSIIfp52M8o4IT1BaT0=";
   };
 
