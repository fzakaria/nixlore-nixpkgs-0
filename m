From: "RuboGubo" <73720453+RuboGubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ace-of-penguins: Update URLs
Date: Sat, 17 Jan 2026 07:26:40 +0000
Message-ID: <480934.patch.83d1e42b411f@nixpkgs.nixlore.dev>
In-Reply-To: <480934@nixpkgs.nixlore.dev>
References: <480934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480934/commits/83d1e42b411f5ea3fa23c978a401208dd4c54a9b
X-GitHub-Login: RuboGubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To improve security and avoid a redirect.
---
 pkgs/by-name/ac/ace-of-penguins/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
index 28ec3c649014..55350d06d71d 100644
--- a/pkgs/by-name/ac/ace-of-penguins/package.nix
+++ b/pkgs/by-name/ac/ace-of-penguins/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.4";
 
   src = fetchurl {
-    url = "http://www.delorie.com/store/ace/ace-${finalAttrs.version}.tar.gz";
+    url = "https://www.delorie.com/store/ace/ace-${finalAttrs.version}.tar.gz";
     hash = "sha256-H+47BTOSGkKHPAYj8z2HOgZ7HuxY8scMAUSRRueaTM4=";
   };
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   meta = {
-    homepage = "http://www.delorie.com/store/ace/";
+    homepage = "https://www.delorie.com/store/ace/";
     description = "Solitaire games in X11";
     longDescription = ''
       The Ace of Penguins is a set of Unix/X solitaire games based on the ones
