From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] haskellPackages.*: drop cdepillabout as maintainer from most packages
Date: Sun, 17 May 2026 14:03:23 +0000
Message-ID: <521260.patch.55bbb3b7c929@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/55bbb3b7c929a5aa68734eb3333d4b0c568cf28e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reaction to pings in haskell related PRs for a long time.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 5 -----
 pkgs/test/haskell/upstreamStackHpackVersion/default.nix      | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 2415e04bb43b..f991371c939c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -198,11 +198,6 @@ package-maintainers:
     - arch-web
     - uusi
   cdepillabout:
-    - cloudy
-    - password
-    - password-instances
-    - pretty-simple
-    - stack
     - termonad
   centromere:
     - nfc
diff --git a/pkgs/test/haskell/upstreamStackHpackVersion/default.nix b/pkgs/test/haskell/upstreamStackHpackVersion/default.nix
index 7787b32c17f3..f8db684bb27e 100644
--- a/pkgs/test/haskell/upstreamStackHpackVersion/default.nix
+++ b/pkgs/test/haskell/upstreamStackHpackVersion/default.nix
@@ -149,7 +149,6 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Test that the stack in Nixpkgs uses the same version of Hpack as the upstream stack release";
-    maintainers = with lib.maintainers; [ cdepillabout ];
 
     # This derivation internally runs a statically-linked version of stack from
     # upstream.  This statically-linked version of stack is only available for
