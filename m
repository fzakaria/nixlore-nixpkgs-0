From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] haskellPackages.algebraic-graphs: allow QuickCheck 2.16
Date: Sun, 17 May 2026 12:36:23 +0000
Message-ID: <521243.patch.a5d168008dfe@nixpkgs.nixlore.dev>
In-Reply-To: <521243@nixpkgs.nixlore.dev>
References: <521243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521243/commits/a5d168008dfe225660a912d3e14b0dc5133f748e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 38bd33f5094e..7e40ed81f42f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1548,6 +1548,10 @@ with haskellLib;
   # https://github.com/haskell-hvr/lzma/issues/45
   lzma = doJailbreak super.lzma;
 
+  # 2026-05-17: allow QuickCheck 2.16
+  # https://github.com/snowleopard/alga/issues/324
+  algebraic-graphs = doJailbreak super.algebraic-graphs;
+
   # chell-quickcheck doesn't work with QuickCheck >= 2.15 with no known fix yet
   # https://github.com/typeclasses/chell/issues/5
   system-filepath = dontCheck super.system-filepath;
