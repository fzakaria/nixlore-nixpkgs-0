From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] haskellPackages: bunch of Clash related fixes
Date: Sun, 06 Dec 2026 17:13:59 +0000
Message-ID: <598371.c7461423490@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371#issuecomment-7461423490
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598371`
Commit: `3b9f156abe65221e1111d07f29cda3011ef9f77e`

---
### `aarch64-darwin`

  ⏩ 47 packages marked as broken and skipped:

- haskellPackages.calamity
- haskellPackages.caps
- haskellPackages.clash-multisignal
- haskellPackages.clash-prelude-quickcheck
- haskellPackages.brush-strokes
- haskellPackages.clash-systemverilog
- haskellPackages.clash-verilog
- haskellPackages.clash-vhdl
- haskellPackages.brush-stroking
- haskellPackages.compaREST
- haskellPackages.colour-space
- haskellPackages.dahdit
- haskellPackages.dahdit-midi
- haskellPackages.dahdit-network
- haskellPackages.dahdit-test
- haskellPackages.dahdit-audio
- haskellPackages.discord-register
- haskellPackages.fakedata-quickcheck
- haskellPackages.finitary-optics
- haskellPackages.goal-core
- haskellPackages.goal-graphical
- haskellPackages.finitary-derive
- haskellPackages.goal-probability
- haskellPackages.hamilton
- haskellPackages.goal-geometry
- haskellPackages.hasktorch-indef
- haskellPackages.hedgehog-gen
- haskellPackages.computational-algebra
- haskellPackages.hasktorch-zoo
- haskellPackages.lambdaya-bus
- haskellPackages.linearmap-category
- haskellPackages.linear-code
- haskellPackages.manifold-random
- haskellPackages.manifolds
- haskellPackages.neural
- haskellPackages.poke
- haskellPackages.posable
- haskellPackages.sized-vector
- haskellPackages.sparse-tensor
- haskellPackages.tensor-safe
- haskellPackages.taiwan-id
- haskellPackages.tropical-geometry
- haskellPackages.type-indexed-queues
- haskellPackages.sized
- haskellPackages.type-natural
- haskellPackages.typedflow
- haskellPackages.typed-streams

  ❌ 29 packages failed to build:

- haskellPackages.bins
- haskellPackages.acts
- haskellPackages.finitary
- haskellPackages.fir
- haskellPackages.emd
- haskellPackages.hmatrix-vector-sized
- haskellPackages.hmatrix-backprop
- haskellPackages.horde-ad
- haskellPackages.dataframe-hasktorch
- haskellPackages.hasktorch
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.a-piece-of-flake
- haskellPackages.ihp-datasync
- haskellPackages.ihp-graphql
- haskellPackages.ihp-datasync-typescript
- haskellPackages.ihp
- haskellPackages.ihp-ide
- haskellPackages.ihp-schema-compiler
- haskellPackages.ox-arrays
- haskellPackages.ihp-hspec
- haskellPackages.roc-id
- haskellPackages.ihp-job-dashboard
- haskellPackages.ihp-welcome
- haskellPackages.ihp-mail
- haskellPackages.ihp-sitemap
- haskellPackages.ihp-ssc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihp-typed-sql
- haskellPackages.ihp-zip

  ✅ 34 packages built:

- haskell.package-list
- haskellPackages.checked-literals
- haskellPackages.clash-prelude
- haskellPackages.clash-shockwaves
- haskellPackages.circuit-notation
- haskellPackages.clash-protocols
- haskellPackages.clash-prelude-hedgehog
- haskellPackages.fakedata
- haskellPackages.clash-lib-hedgehog
- haskellPackages.ghc-typelits-extra
- haskellPackages.ghc-typelits-knownnat
- haskellPackages.ghc-typelits-natnormalise
- haskellPackages.clash-lib
- haskellPackages.clashilator
- haskellPackages.hedgehog-fakedata
- haskellPackages.clash-ghc
- haskellPackages.ihp-context
- haskellPackages.clash-shake
- haskellPackages.ice40-prim
- haskellPackages.clash-vexriscv
- haskellPackages.ihp-modal
- haskellPackages.ihp-pagehead
- haskellPackages.clash-finite
- haskellPackages.clash-protocols-base
- haskellPackages.lion
- haskellPackages.modular
- haskellPackages.matrix-static
- haskellPackages.quickcheck-string-random
- haskellPackages.typerep-map
- haskellPackages.non-negative-time-diff
- haskellPackages.string-random
- haskellPackages.retroclash-lib
- haskellPackages.retroclash-sim
- haskellPackages.risc-v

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
