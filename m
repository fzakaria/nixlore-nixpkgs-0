From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-colorized: 0-unstable-2019-12-05 -> 0-unstable-2026-06-24
Date: Wed, 07 Oct 2026 20:27:21 +0000
Message-ID: <571487.patch.adac21c0675b@nixpkgs.nixlore.dev>
In-Reply-To: <571487@nixpkgs.nixlore.dev>
References: <571487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571487/commits/adac21c0675b77c4dafbaa8bd6f63df799112b49
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-colorized/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gu/guile-colorized/package.nix b/pkgs/by-name/gu/guile-colorized/package.nix
index 90a24df13f24..30a571245cb1 100644
--- a/pkgs/by-name/gu/guile-colorized/package.nix
+++ b/pkgs/by-name/gu/guile-colorized/package.nix
@@ -6,12 +6,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "guile-colorized";
-  version = "0-unstable-2019-12-05";
+  version = "0-unstable-2026-06-24";
 
   src = fetchgit {
     url = "https://gitlab.com/NalaGinrut/guile-colorized";
-    rev = "1625a79f0e31849ebd537e2a58793fb45678c58f";
-    hash = "sha256-MxRFt3dPOBA/u2RbdnwWCfS6qjnVYtiuV7K+B6SFp4w=";
+    rev = "f9dfbde0cf0a7c72d29ad9efff22a69af85f0894";
+    hash = "sha256-RNQRePn3p2ItxrY9LYFK7sKBPCEOjUU0Ztt418XgA2I=";
   };
 
   strictDeps = true;
