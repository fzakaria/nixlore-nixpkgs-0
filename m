From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kermit-terminal: migrate to pcre2
Date: Wed, 17 Jun 2026 07:42:51 +0000
Message-ID: <532565.patch.eaa2469ee185@nixpkgs.nixlore.dev>
In-Reply-To: <532565@nixpkgs.nixlore.dev>
References: <532565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532565/commits/eaa2469ee1859d5d6eb627543993d722969ffedf
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kermit-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/kermit-terminal/package.nix b/pkgs/by-name/ke/kermit-terminal/package.nix
index 677d51238628..efb35f8fe2ed 100644
--- a/pkgs/by-name/ke/kermit-terminal/package.nix
+++ b/pkgs/by-name/ke/kermit-terminal/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   gtk3,
-  pcre,
+  pcre2,
   pkg-config,
   vte,
   nixosTests,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    pcre
+    pcre2
     vte
   ];
 
