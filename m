From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell.packages.microhs.haskeline: 0.8.4.1 -> 0.8.5.0
Date: Fri, 24 Jul 2026 21:23:53 +0000
Message-ID: <545393.patch.08f0950a502f@nixpkgs.nixlore.dev>
In-Reply-To: <545393@nixpkgs.nixlore.dev>
References: <545393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545393/commits/08f0950a502fb801337fb4254191b9d0529fb441
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(To fix evaluation.)
---
 pkgs/development/haskell-modules/configuration-microhs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-microhs.nix b/pkgs/development/haskell-modules/configuration-microhs.nix
index 2ff46089a727..cc9c449cdc41 100644
--- a/pkgs/development/haskell-modules/configuration-microhs.nix
+++ b/pkgs/development/haskell-modules/configuration-microhs.nix
@@ -52,7 +52,7 @@ self: super: {
   ghci = null;
   haddock-api = markBroken self.haddock-api_2_29_1; # depends on ghc
   haddock-library = markBroken self.haddock-library_1_11_0; # depends on ghc
-  haskeline = doDistribute self.haskeline_0_8_4_1;
+  haskeline = doDistribute self.haskeline_0_8_5_0;
   hpc = markBroken self.hpc_0_7_0_2;
   integer-gmp = markBroken self.integer-gmp_1_1;
   libiserv = null;
