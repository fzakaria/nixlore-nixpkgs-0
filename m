From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmix: remove nativeBuildInputs pandoc
Date: Tue, 22 Jul 2025 23:39:25 +0000
Message-ID: <427597.patch.f80037b84c6f@nixpkgs.nixlore.dev>
In-Reply-To: <427597@nixpkgs.nixlore.dev>
References: <427597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427597/commits/f80037b84c6fa1302c7ba805da455d208073ef09
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmix/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pm/pmix/package.nix b/pkgs/by-name/pm/pmix/package.nix
index d4eed1fef336..10149bcdf43c 100644
--- a/pkgs/by-name/pm/pmix/package.nix
+++ b/pkgs/by-name/pm/pmix/package.nix
@@ -15,7 +15,6 @@
   hwloc,
   munge,
   zlib,
-  pandoc,
   gitMinimal,
 }:
 
@@ -39,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    pandoc
     perl
     autoconf
     automake
