From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.no-recursion: drop obsolete override
Date: Fri, 24 Jul 2026 21:23:51 +0000
Message-ID: <545393.patch.a1beaf280313@nixpkgs.nixlore.dev>
In-Reply-To: <545393@nixpkgs.nixlore.dev>
References: <545393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545393/commits/a1beaf280313ee5e11d7a3191bf1eadd09117522
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 39da0bb6c215..0eed600b3d5b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1614,10 +1614,6 @@ with haskellLib;
   yaya-quickcheck = doJailbreak super.yaya-quickcheck;
   yaya-unsafe = doJailbreak super.yaya-unsafe;
 
-  # 2026-07-02: allow doctest 0.25
-  # https://github.com/sellout/no-recursion/issues/46
-  no-recursion = warnAfterVersion "0.4.0.0" (doJailbreak super.no-recursion);
-
   # https://github.com/ghcjs/jsaddle/pull/165
   jsaddle-warp = appendPatch (fetchpatch {
     name = "add-threaded-flag";
