From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.qtstyleplugins: drop gtk2 style
Date: Thu, 23 Jul 2026 23:19:09 +0000
Message-ID: <545068.patch.1aa19f748005@nixpkgs.nixlore.dev>
In-Reply-To: <545068@nixpkgs.nixlore.dev>
References: <545068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545068/commits/1aa19f748005902074987f547877a786427dfae0
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qtstyleplugins/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qtstyleplugins/default.nix b/pkgs/development/libraries/qtstyleplugins/default.nix
index 1af92dedd108..0caaac4b58df 100644
--- a/pkgs/development/libraries/qtstyleplugins/default.nix
+++ b/pkgs/development/libraries/qtstyleplugins/default.nix
@@ -5,7 +5,6 @@
   fetchpatch,
   qmake,
   pkg-config,
-  gtk2,
 }:
 
 mkDerivation {
@@ -36,7 +35,6 @@ mkDerivation {
     pkg-config
     qmake
   ];
-  buildInputs = [ gtk2 ];
 
   meta = {
     description = "Additional style plugins for Qt5, including BB10, GTK, Cleanlooks, Motif, Plastique";
