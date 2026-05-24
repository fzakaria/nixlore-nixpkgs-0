From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postfix: 3.10.7 -> 3.10.8
Date: Sun, 24 May 2026 16:53:40 +0000
Message-ID: <523681.patch.c2bb084f185e@nixpkgs.nixlore.dev>
In-Reply-To: <523681@nixpkgs.nixlore.dev>
References: <523681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523681/commits/c2bb084f185efd10a0bb4cd8bffb8246604f6590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postfix.org/announcements/postfix-3.10.8.html
(cherry picked from commit bcfc60d4a6be90298124fbc79da34476b3468219)
---
 pkgs/by-name/po/postfix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index 096f5844275b..9314ec57055a 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -74,11 +74,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "postfix";
-  version = "3.10.7";
+  version = "3.10.8";
 
   src = fetchurl {
-    url = "https://de.postfix.org/ftpmirror/official/postfix-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/NP/cIBq5/CoLntcMB4vT8+mpomi27Oz8bXlIIEVeIo=";
+    url = "http://ftp.porcupine.org/mirrors/postfix-release/official/postfix-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MdSz64CT2CO1oVH1cXGf98BGJXG8leZEDYfKUlv7CWw=";
   };
 
   nativeBuildInputs = [
