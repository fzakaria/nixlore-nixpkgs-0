From: "minosimo" <github@oddlypresent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiki-js: 2.5.312 -> 2.5.317
Date: Thu, 19 Nov 2026 12:11:24 +0000
Message-ID: <590403.patch.7d40c1d9ecee@nixpkgs.nixlore.dev>
In-Reply-To: <590403@nixpkgs.nixlore.dev>
References: <590403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590403/commits/7d40c1d9eceeff849d5a6b0edb1054da1a7812e5
X-GitHub-Login: minosimo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37d5b794c320fffd56b1801f230e1c206390acc1)
---
 pkgs/by-name/wi/wiki-js/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index 398c2e62ba7c..6c21ce540c7b 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -7,11 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wiki-js";
-  version = "2.5.312";
+
+  version = "2.5.317";
 
   src = fetchurl {
-    url = "https://github.com/Requarks/wiki/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
-    hash = "sha256-J87NrQ+zkUlREe0lGERFFAEW8EFysK5RJhM6OUVI1J0=";
+    url = "https://github.com/Requarks/wiki-v2/releases/download/v${finalAttrs.version}/wiki-js.tar.gz";
+    hash = "sha256-z2Gfr4GBu/7RVbcbr3RGkIEeIcXlOuHOyphQnnW23Zs=";
   };
 
   # Unpack the tarball into a subdir. All the contents are copied into `$out`.
