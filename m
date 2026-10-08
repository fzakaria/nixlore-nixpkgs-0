From: "Leon Klingele" <l.klingele@gridx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 16:20:03 +0000
Message-ID: <571792.patch.4b4931b2f5d2@nixpkgs.nixlore.dev>
In-Reply-To: <571792@nixpkgs.nixlore.dev>
References: <571792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571792/commits/4b4931b2f5d285574aa1fbdbbf58e6aab595d31c
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://go.dev/doc/devel/release#go1.27.minor
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 5699d79277c8..ed2d68a3c6a9 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27.1";
+  version = "1.27.2";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-TkCKuuEm2Ra2FkYnGT8sVPDjyhMS1pO4bbRfhiqyOLE=";
+    hash = "sha256-A0ldorpkiU1A9cSZLklFT6eLUGkGBP+Stq//UIG3bmI=";
   };
 
   strictDeps = true;
