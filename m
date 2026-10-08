From: "Leon Klingele" <l.klingele@gridx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 20:55:59 +0000
Message-ID: <571871.patch.423bc95d0ed4@nixpkgs.nixlore.dev>
In-Reply-To: <571871@nixpkgs.nixlore.dev>
References: <571871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571871/commits/423bc95d0ed475b23dada7d1f9a6a6b66e9bede3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://go.dev/doc/devel/release#go1.27.minor
(cherry picked from commit 4b4931b2f5d285574aa1fbdbbf58e6aab595d31c)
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
