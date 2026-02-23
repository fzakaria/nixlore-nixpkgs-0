From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] haskell.packages.ghc914.boring: jailbreak
Date: Mon, 23 Feb 2026 22:20:29 +0000
Message-ID: <493468.patch.9faf3c4a8ca0@nixpkgs.nixlore.dev>
In-Reply-To: <493468@nixpkgs.nixlore.dev>
References: <493468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493468/commits/9faf3c4a8ca0b9d5e4777f197c8bdd724f086b63
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index ef0bda7c5e8b..ba8b6971d29d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -86,6 +86,8 @@ with haskellLib;
   primitive = doJailbreak (dontCheck super.primitive); # base <4.22 and a lot of dependencies on packages not yet working.
   splitmix = doJailbreak super.splitmix; # base <4.22
 
+  # https://github.com/phadej/boring/issues/48
+  boring = doJailbreak super.boring;
   # https://github.com/haskellari/indexed-traversable/issues/49
   indexed-traversable = doJailbreak super.indexed-traversable;
   # https://github.com/haskellari/indexed-traversable/issues/50
