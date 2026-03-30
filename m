From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fwts: remove pcre
Date: Mon, 30 Mar 2026 17:57:41 +0000
Message-ID: <505060.patch.7f5c1b254d4f@nixpkgs.nixlore.dev>
In-Reply-To: <505060@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060/commits/7f5c1b254d4f97349bd5e664d33a022180c196b9
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fines and usage seems fine too
see #356387 for deprecation
---
 pkgs/os-specific/linux/fwts/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
index 1b71fd352576..c1a893b72b24 100644
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ b/pkgs/os-specific/linux/fwts/default.nix
@@ -5,7 +5,6 @@
   autoreconfHook,
   pkg-config,
   glib,
-  pcre,
   json_c,
   flex,
   bison,
@@ -35,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    pcre
     json_c
     flex
     bison
