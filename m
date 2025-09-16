From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freecell-solver: remove unused `libtap` dependency
Date: Tue, 16 Sep 2025 02:53:17 +0000
Message-ID: <443322.patch.bfa1361ad136@nixpkgs.nixlore.dev>
In-Reply-To: <443322@nixpkgs.nixlore.dev>
References: <443322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443322/commits/bfa1361ad136bc405a3a289aa37f3e7f3dc76af9
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was replaced with cmocka.
---
 pkgs/by-name/fr/freecell-solver/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fr/freecell-solver/package.nix b/pkgs/by-name/fr/freecell-solver/package.nix
index 5f9411e2febb..8c962bbb5155 100644
--- a/pkgs/by-name/fr/freecell-solver/package.nix
+++ b/pkgs/by-name/fr/freecell-solver/package.nix
@@ -6,7 +6,6 @@
   cmocka,
   gmp,
   gperf,
-  libtap,
   ninja,
   perl,
   pkg-config,
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gmp
-    libtap
     rinutils
   ];
 
