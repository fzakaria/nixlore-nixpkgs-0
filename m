From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] kermit-terminal: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:32 +0000
Message-ID: <544903.patch.360868e75a1f@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/360868e75a1f293a737947a0ceeb694e63b74a32
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
closes #532565

Validated using diffoscope, package output is identical with and without pcre.
No mention of pcre in upstream sources.
---
 pkgs/by-name/ke/kermit-terminal/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ke/kermit-terminal/package.nix b/pkgs/by-name/ke/kermit-terminal/package.nix
index 677d51238628..bc74c936a3ab 100644
--- a/pkgs/by-name/ke/kermit-terminal/package.nix
+++ b/pkgs/by-name/ke/kermit-terminal/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   cmake,
   gtk3,
-  pcre,
   pkg-config,
   vte,
   nixosTests,
@@ -33,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    pcre
     vte
   ];
 
