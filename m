From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: patch for compile-time infinite loop
Date: Sun, 06 Dec 2026 18:18:48 +0000
Message-ID: <598403.c7462373019@nixpkgs.nixlore.dev>
In-Reply-To: <598403@nixpkgs.nixlore.dev>
References: <598403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598403#issuecomment-7462373019
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598403`
Commit: `ffad7c389f2db9c07ae8889f008288314a5d8323`

---
### `aarch64-darwin`

  ⏩ 59 packages marked as broken and skipped:

- haskellPackages.clash-finite
- haskellPackages.calamity
- haskellPackages.caps
- haskellPackages.clash-prelude-quickcheck
- haskellPackages.clash-multisignal
- haskellPackages.circuit-notation
- haskellPackages.clash-protocols-base
- haskellPackages.brush-strokes
- haskellPackages.clash-systemverilog
- haskellPackages.clash-verilog
- haskellPackages.clash-vhdl
- haskellPackages.colour-space
- haskellPackages.compaREST
- haskellPackages.clashilator
- haskellPackages.dahdit
- haskellPackages.dahdit-audio
- haskellPackages.dahdit-midi
- haskellPackages.dahdit-network
- haskellPackages.dahdit-test
- haskellPackages.brush-stroking
- haskellPackages.discord-register
- haskellPackages.computational-algebra
- haskellPackages.finitary-derive
- haskellPackages.finitary-optics
- haskellPackages.goal-core
- haskellPackages.goal-geometry
- haskellPackages.goal-graphical
- haskellPackages.goal-probability
- haskellPackages.hamilton
- haskellPackages.hasktorch-indef
- haskellPackages.hasktorch-zoo
- haskellPackages.hedgehog-gen
- haskellPackages.ice40-prim
- haskellPackages.linear-code
- haskellPackages.linearmap-category
- haskellPackages.manifold-random
- haskellPackages.manifolds
- haskellPackages.neural
- haskellPackages.poke
- haskellPackages.posable
- haskellPackages.retroclash-lib
- haskellPackages.risc-v
- haskellPackages.sized
- haskellPackages.sized-vector
- haskellPackages.sparse-tensor
- haskellPackages.taiwan-id
- haskellPackages.tensor-safe
- haskellPackages.tropical-geometry
- haskellPackages.type-indexed-queues
- haskellPackages.type-natural
- haskellPackages.typed-streams
- haskellPackages.typedflow
- haskellPackages.lion
- haskellPackages.lambdaya-bus
- haskellPackages.retroclash-sim
- haskellPackages.clash-lib-hedgehog_1_10_4
- haskellPackages.clash-lib-hedgehog
- haskellPackages.clash-protocols
- haskellPackages.clash-vexriscv

  ❌ 29 packages failed to build:

- haskellPackages.bins
- haskellPackages.acts
- haskellPackages.emd
- haskellPackages.finitary
- haskellPackages.fir
- haskellPackages.dataframe-hasktorch
- haskellPackages.a-piece-of-flake
- haskellPackages.hasktorch
- haskellPackages.hmatrix-backprop
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.hmatrix-vector-sized
- haskellPackages.horde-ad
- haskellPackages.ihp-datasync
- haskellPackages.ihp-hspec
- haskellPackages.ihp-ide
- haskellPackages.ihp-job-dashboard
- haskellPackages.ihp-mail
- haskellPackages.ihp-schema-compiler
- haskellPackages.ihp-sitemap
- haskellPackages.ihp-ssc
- haskellPackages.ihp-typed-sql
- haskellPackages.ihp-welcome
- haskellPackages.ihp-zip
- haskellPackages.ihp-datasync-typescript
- haskellPackages.ihp
- haskellPackages.ox-arrays
- haskellPackages.ihaskell-dataframe
- haskellPackages.roc-id
- haskellPackages.ihp-graphql

  ✅ 17 packages built:

- haskellPackages.ghc-typelits-extra
- haskellPackages.ghc-typelits-knownnat
- haskellPackages.ghc-typelits-natnormalise
- haskellPackages.ihp-context
- haskellPackages.checked-literals
- haskellPackages.ihp-modal
- haskellPackages.ihp-pagehead
- haskellPackages.matrix-static
- haskellPackages.modular
- haskellPackages.non-negative-time-diff
- haskellPackages.typerep-map
- haskellPackages.clash-prelude
- haskellPackages.clash-shockwaves
- haskellPackages.clash-lib
- haskellPackages.clash-ghc
- haskellPackages.clash-shake
- haskellPackages.clash-prelude-hedgehog

---

haskellPackages.ox-arrays
<pre>[5 of 7] Compiling Data.Array.Strided.Arith.Internal ( ops/Data/Array/Strided/Arith/Internal.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal.o, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal.dyn_o )
[6 of 7] Compiling Data.Array.Strided.Arith ( ops/Data/Array/Strided/Arith.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith.o, dist/build/strided-array-ops/Data/Array/Strided/Arith.dyn_o )
[7 of 7] Compiling Data.Array.Strided ( ops/Data/Array/Strided.hs, dist/build/strided-array-ops/Data/Array/Strided.o, dist/build/strided-array-ops/Data/Array/Strided.dyn_o )
[1 of 7] Compiling Data.Array.Strided.Arith.Internal.Lists.TH ( ops/Data/Array/Strided/Arith/Internal/Lists/TH.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal/Lists/TH.p_o )
[2 of 7] Compiling Data.Array.Strided.Arith.Internal.Lists ( ops/Data/Array/Strided/Arith/Internal/Lists.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal/Lists.p_o )
[3 of 7] Compiling Data.Array.Strided.Arith.Internal.Foreign ( ops/Data/Array/Strided/Arith/Internal/Foreign.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal/Foreign.p_o )
[4 of 7] Compiling Data.Array.Strided.Array ( ops/Data/Array/Strided/Array.hs, dist/build/strided-array-ops/Data/Array/Strided/Array.p_o )
[5 of 7] Compiling Data.Array.Strided.Arith.Internal ( ops/Data/Array/Strided/Arith/Internal.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith/Internal.p_o )
[6 of 7] Compiling Data.Array.Strided.Arith ( ops/Data/Array/Strided/Arith.hs, dist/build/strided-array-ops/Data/Array/Strided/Arith.p_o )
[7 of 7] Compiling Data.Array.Strided ( ops/Data/Array/Strided.hs, dist/build/strided-array-ops/Data/Array/Strided.p_o )
cbits/arith.c:9:10: error:
     fatal error: &#x27;threads.h&#x27; file not found
        9 | #include &lt;threads.h&gt;
          |          ^~~~~~~~~~~
  |
9 | #include &lt;threads.h&gt;
  |          ^

1 error generated.
`clang&#x27; failed in phase `C Compiler&#x27;. (Exit code: 1)</pre>
