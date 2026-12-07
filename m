From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.clash-finite: unbreak
Date: Mon, 07 Dec 2026 14:58:58 +0000
Message-ID: <598789.c7486039927@nixpkgs.nixlore.dev>
In-Reply-To: <598789@nixpkgs.nixlore.dev>
References: <598789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598789#issuecomment-7486039927
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598789`
Commit: `210d6ea1b695f06024a65160517658de94254ae7`

---
### `aarch64-darwin`

  ⏩ 58 packages marked as broken and skipped:

- haskellPackages.caps
- haskellPackages.clash-multisignal
- haskellPackages.circuit-notation
- haskellPackages.calamity
- haskellPackages.clash-prelude-quickcheck
- haskellPackages.brush-strokes
- haskellPackages.clash-protocols-base
- haskellPackages.clash-systemverilog
- haskellPackages.clash-verilog
- haskellPackages.clash-vhdl
- haskellPackages.clashilator
- haskellPackages.colour-space
- haskellPackages.compaREST
- haskellPackages.brush-stroking
- haskellPackages.dahdit
- haskellPackages.dahdit-audio
- haskellPackages.dahdit-midi
- haskellPackages.dahdit-network
- haskellPackages.dahdit-test
- haskellPackages.computational-algebra
- haskellPackages.discord-register
- haskellPackages.finitary-derive
- haskellPackages.finitary-optics
- haskellPackages.goal-geometry
- haskellPackages.goal-graphical
- haskellPackages.goal-probability
- haskellPackages.goal-core
- haskellPackages.hamilton
- haskellPackages.hasktorch-indef
- haskellPackages.hasktorch-zoo
- haskellPackages.hedgehog-gen
- haskellPackages.ice40-prim
- haskellPackages.lambdaya-bus
- haskellPackages.linear-code
- haskellPackages.linearmap-category
- haskellPackages.lion
- haskellPackages.manifold-random
- haskellPackages.manifolds
- haskellPackages.neural
- haskellPackages.poke
- haskellPackages.posable
- haskellPackages.retroclash-lib
- haskellPackages.risc-v
- haskellPackages.clash-protocols
- haskellPackages.sized-vector
- haskellPackages.sparse-tensor
- haskellPackages.taiwan-id
- haskellPackages.tensor-safe
- haskellPackages.tropical-geometry
- haskellPackages.type-indexed-queues
- haskellPackages.type-natural
- haskellPackages.sized
- haskellPackages.typedflow
- haskellPackages.typed-streams
- haskellPackages.clash-vexriscv
- haskellPackages.clash-lib-hedgehog_1_10_4
- haskellPackages.clash-lib-hedgehog
- haskellPackages.retroclash-sim

  ❌ 29 packages failed to build:

- haskellPackages.bins
- haskellPackages.acts
- haskellPackages.emd
- haskellPackages.finitary
- haskellPackages.fir
- haskellPackages.a-piece-of-flake
- haskellPackages.hmatrix-backprop
- haskellPackages.hmatrix-vector-sized
- haskellPackages.horde-ad
- haskellPackages.ihp
- haskellPackages.ihp-datasync-typescript
- haskellPackages.ihp-graphql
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
- haskellPackages.ox-arrays
- haskellPackages.roc-id
- haskellPackages.ihp-datasync
- haskellPackages.hasktorch
- haskellPackages.dataframe-hasktorch
- haskellPackages.ihaskell-dataframe
- haskellPackages.hasktorch-CudaHashMap

  ✅ 19 packages built:

- haskell.package-list
- haskellPackages.ghc-typelits-knownnat
- haskellPackages.ghc-typelits-natnormalise
- haskellPackages.ghc-typelits-extra
- haskellPackages.checked-literals
- haskellPackages.clash-prelude
- haskellPackages.clash-finite
- haskellPackages.ihp-context
- haskellPackages.ihp-modal
- haskellPackages.ihp-pagehead
- haskellPackages.matrix-static
- haskellPackages.modular
- haskellPackages.non-negative-time-diff
- haskellPackages.clash-prelude-hedgehog
- haskellPackages.typerep-map
- haskellPackages.clash-shockwaves
- haskellPackages.clash-lib
- haskellPackages.clash-ghc
- haskellPackages.clash-shake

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
