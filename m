From: "Ramses" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lilypond: remove empty patches array
Date: Sun, 26 Apr 2026 14:56:30 +0000
Message-ID: <513713.patch.1f9b96afaa22@nixpkgs.nixlore.dev>
In-Reply-To: <513713@nixpkgs.nixlore.dev>
References: <513713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513713/commits/1f9b96afaa22d9267e258d89dd638415917437a0
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thomas Butter <thomas@gmx.net>
---
 pkgs/by-name/li/lilypond/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
index 011082c5345b..7e1265019c13 100644
--- a/pkgs/by-name/li/lilypond/package.nix
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -78,8 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "mem=mf2pt1" "mem=$PWD/mf/mf2pt1"
   '';
 
-  patches = [ ];
-
   strictDeps = true;
 
   depsBuildBuild = [
