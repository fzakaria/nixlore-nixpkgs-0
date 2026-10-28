From: "minosimo" <github@oddlypresent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: 2.5.312 -> 2.5.317
Date: Wed, 28 Oct 2026 11:24:26 +0000
Message-ID: <580009.patch.37d5b794c320@nixpkgs.nixlore.dev>
In-Reply-To: <580009@nixpkgs.nixlore.dev>
References: <580009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580009/commits/37d5b794c320fffd56b1801f230e1c206390acc1
X-GitHub-Login: minosimo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index ad27320167d0..4853f4d0d89c 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js";
-  version = "2.5.314";
+  version = "2.5.317";
 
   src = fetchurl {
-    url = "https://github.com/Requarks/wiki/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-ejczesSZ+z/NFotTsTa6inmzyBnbGFDCc9tnl0Mg/bc=";
+    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
+    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
   };
 
   # Unpack the tarball into a subdir. All the contents are copied into `$out`.
