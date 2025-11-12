From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] top-level/release-haskell.nix: test some pkgs with MicroHs
Date: Wed, 12 Nov 2025 03:58:44 +0000
Message-ID: <460845.patch.74f842ffbed2@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845/commits/74f842ffbed24fdce1f702e7b3e71e2b06ceb431
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 1515645fb40e..fab634c34802 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -574,6 +574,23 @@ let
         compilerNames.ghc9122
         compilerNames.ghc9123
       ] released;
+
+      # MicroHs
+      array = [
+        compilerNames.microhs
+      ];
+      ghc-compat = [
+        compilerNames.microhs
+      ];
+      hscolour = [
+        compilerNames.microhs
+      ];
+      MicroCabal = [
+        compilerNames.microhs
+      ];
+      random = [
+        compilerNames.microhs
+      ];
     })
     {
       mergeable = pkgs.releaseTools.aggregate {
