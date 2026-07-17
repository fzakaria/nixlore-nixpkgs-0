From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskellPackages: drop various obsolete overrides after hackage bump
Date: Fri, 17 Jul 2026 20:40:39 +0000
Message-ID: <543047.patch.c818fb7e5332@nixpkgs.nixlore.dev>
In-Reply-To: <543047@nixpkgs.nixlore.dev>
References: <543047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543047/commits/c818fb7e53321dcc5471f3fbb466e2300e81393c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3eaa469e9b26..48d2977a71c4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1584,10 +1584,6 @@ with haskellLib;
   # https://codeberg.org/daniel-casanueva/graphviz/issues/7
   graphviz = doJailbreak super.graphviz;
 
-  # 2026-07-02: allow QuickCheck 2.16
-  # https://github.com/maralorn/haskell-taskwarrior/issues/14
-  taskwarrior = doJailbreak super.taskwarrior;
-
   # 2026-05-17: allow QuickCheck 2.16
   # https://github.com/haskell-hvr/lzma/issues/45
   lzma = doJailbreak super.lzma;
@@ -1605,11 +1601,6 @@ with haskellLib;
   servant-auth-client = doJailbreak super.servant-auth-client;
   servant-auth-server = doJailbreak super.servant-auth-server;
 
-  # 2026-06-28: allow doctest 0.25
-  # https://github.com/haskell-servant/servant/issues/1890
-  servant-auth-docs = doJailbreak super.servant-auth-docs;
-  servant-swagger = doJailbreak super.servant-swagger;
-
   # 2026-06-29: allow doctest 0.25
   # https://github.com/sellout/yaya/issues/91
   yaya = doJailbreak super.yaya;
@@ -1718,10 +1709,6 @@ with haskellLib;
   # https://github.com/mpickering/eventlog2html/issues/195
   eventlog2html = doJailbreak super.eventlog2html;
 
-  # 2026-07-02: allow ghc-events 0.21, transformers 0.6.3
-  # https://github.com/haskell/ThreadScope/issues/148
-  threadscope = doJailbreak super.threadscope;
-
   # 2026-07-02: allow base 4.21 and template-haskell 2.23
   # https://github.com/luke-clifton/shh/issues/85
   shh = doJailbreak super.shh;
