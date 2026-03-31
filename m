From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] krita: remove ilmbase dependency to unbreak build
Date: Tue, 31 Mar 2026 19:00:28 +0000
Message-ID: <505423.patch.792d56f29c4d@nixpkgs.nixlore.dev>
In-Reply-To: <505423@nixpkgs.nixlore.dev>
References: <505423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505423/commits/792d56f29c4d1d5d3c0c552ff7b7ee249822cd93
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08782d935c44568eeb2121307cf9af196ffa09a3)
---
 pkgs/by-name/kr/krita/generic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/kr/krita/generic.nix b/pkgs/by-name/kr/krita/generic.nix
index efbe92621424..268d513c5c82 100644
--- a/pkgs/by-name/kr/krita/generic.nix
+++ b/pkgs/by-name/kr/krita/generic.nix
@@ -39,7 +39,6 @@
   xsimd,
   poppler,
   curl,
-  ilmbase,
   immer,
   kseexpr,
   lager,
@@ -118,7 +117,6 @@ mkDerivation rec {
     xsimd
     poppler
     curl
-    ilmbase
     immer
     kseexpr
     libmypaint
