From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: clean up arm overrides
Date: Tue, 15 Sep 2026 17:19:24 +0000
Message-ID: <563642.patch.eb894c16f473@nixpkgs.nixlore.dev>
In-Reply-To: <563642@nixpkgs.nixlore.dev>
References: <563642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563642/commits/eb894c16f4737be7aec454e1fe95213c16cc179c
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-arm.nix     | 22 -------------------
 1 file changed, 22 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index faa5ce5d223d..1d57192d341d 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -56,55 +56,33 @@ self: super:
   # Doctests fail on aarch64 due to a GHCi linking bug
   # https://gitlab.haskell.org/ghc/ghc/-/issues/15275#note_295437
   # TODO: figure out if needed on aarch32 as well
-  BNFC = dontCheck super.BNFC;
   C-structs = dontCheck super.C-structs;
-  Chart-tests = dontCheck super.Chart-tests;
   Jikka = dontCheck super.Jikka;
-  accelerate = dontCheck super.accelerate;
   ad = dontCheck super.ad;
   autoapply = dontCheck super.autoapply;
   construct = dontCheck super.construct;
-  exact-real = dontCheck super.exact-real;
   flight-kml = dontCheck super.flight-kml;
-  focuslist = dontCheck super.focuslist;
   grammatical-parsers = dontCheck super.grammatical-parsers;
-  greskell = dontCheck super.greskell;
   groupBy = dontCheck super.groupBy;
-  haskell-time-range = dontCheck super.haskell-time-range;
-  headroom = dontCheck super.headroom;
   hgeometry = dontCheck super.hgeometry;
   hhp = dontCheck super.hhp;
   hsakamai = dontCheck super.hsakamai;
-  hsemail-ns = dontCheck super.hsemail-ns;
-  html-validator-cli = dontCheck super.html-validator-cli;
   hw-fingertree-strict = dontCheck super.hw-fingertree-strict;
   hw-packed-vector = dontCheck super.hw-packed-vector;
-  hw-prim = dontCheck super.hw-prim;
   hw-xml = dontCheck super.hw-xml;
-  language-nix = dontCheck super.language-nix;
-  lens-regex = dontCheck super.lens-regex;
   meep = dontCheck super.meep;
-  openapi3 = dontCheck super.openapi3;
   orbits = dontCheck super.orbits;
   ranged-list = dontCheck super.ranged-list;
   rank2classes = dontCheck super.rank2classes;
-  schedule = dontCheck super.schedule;
   static = dontCheck super.static;
   strict-writer = dontCheck super.strict-writer;
   termonad = dontCheck super.termonad;
-  trifecta = dontCheck super.trifecta;
   twiml = dontCheck super.twiml;
   twitter-conduit = dontCheck super.twitter-conduit;
   validationt = dontCheck super.validationt;
   vgrep = dontCheck super.vgrep;
-  vinyl = dontCheck super.vinyl;
   vulkan-utils = dontCheck super.vulkan-utils;
-  xml-html-qq = dontCheck super.xml-html-qq;
   yaml-combinators = dontCheck super.yaml-combinators;
-  yesod-paginator = dontCheck super.yesod-paginator;
-
-  # https://github.com/ekmett/half/issues/35
-  half = dontCheck super.half;
 
   # We disable profiling on aarch64, so tests naturally fail
   ghc-prof = dontCheck super.ghc-prof;
