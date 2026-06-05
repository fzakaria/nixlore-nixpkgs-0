From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stellar-core: 26.1.0 -> 27.0.0, disable flaky PostgreSQL test
Date: Fri, 05 Jun 2026 16:22:48 +0000
Message-ID: <527392.c4633475635@nixpkgs.nixlore.dev>
In-Reply-To: <527392@nixpkgs.nixlore.dev>
References: <527392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527392#issuecomment-4633475635
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527392`
Commit: `f2ea576bd6487afe22bd191251a145aba3fdca87`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- stellar-core

---
### `aarch64-linux`

  :x: 1 package failed to build:

- stellar-core

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- stellar-core

---

stellar-core
<pre>   Compiling rand v0.8.5
   Compiling addr2line v0.25.1
   Compiling serde_derive v1.0.192
   Compiling cfg_eval v0.1.2
   Compiling num-derive v0.4.1
   Compiling derive_arbitrary v1.3.2
   Compiling curve25519-dalek-derive v0.1.1
   Compiling cxxbridge-macro v1.0.97
   Compiling arbitrary v1.3.2
   Compiling backtrace v0.3.76
   Compiling ed25519-dalek v2.2.0
   Compiling crate-git-revision v0.0.6
   Compiling stellar-strkey v0.0.13
   Compiling stellar-xdr v23.0.0
   Compiling soroban-env-common v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-xdr v25.0.0 (https://github.com/stellar/rs-stellar-xdr?rev=99c73b18ccd68bc3439be30801da6261b193d2da#99c73b18)
   Compiling soroban-env-macros v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-quorum-analyzer v0.1.0 (https://github.com/stellar/stellar-quorum-analyzer?rev=174d2a89c7e676000ef4ee2998959681a55befec#174d2a89)
   Compiling soroban-synth-wasm v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-core v0.1.0 (/build/source/src/rust)</pre>

---

stellar-core
<pre>   Compiling crate-git-revision v0.0.6
   Compiling stellar-strkey v0.0.13
   Compiling stellar-xdr v23.0.0
   Compiling soroban-env-common v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-xdr v25.0.0 (https://github.com/stellar/rs-stellar-xdr?rev=99c73b18ccd68bc3439be30801da6261b193d2da#99c73b18)
   Compiling soroban-env-macros v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-quorum-analyzer v0.1.0 (https://github.com/stellar/stellar-quorum-analyzer?rev=174d2a89c7e676000ef4ee2998959681a55befec#174d2a89)
   Compiling soroban-synth-wasm v23.0.0 (https://github.com/stellar/rs-soroban-env?rev=688bc34e6cd15c71742139e625268c7f30f55a92#688bc34e)
   Compiling stellar-core v0.1.0 (/build/source/src/rust)
error: could not compile `stellar-core` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name rust_stellar_core --edition=2021 src/rust/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type staticlib --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 -C debuginfo=2 --cfg &#x27;feature=&quot;testutils&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;next&quot;, &quot;testutils&quot;, &quot;tracy&quot;, &quot;unified&quot;))&#x27; -C metadata=022b80043dbc1194 -C extra-filename=-2f3f18b94c48326b --out-dir /build/source/target/release/deps -C linker=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/release/deps --extern backtrace=/build/source/target/release/deps/libbacktrace-ae95166f13d0413f.rlib --extern base64=/build/source/target/release/deps/libbase64-b995d930a2d839f3.rlib --extern cxx=/build/source/target/release/deps/libcxx-891ae48ee01a0be7.rlib --extern ed25519_dalek=/build/source/target/release/deps/libed25519_dalek-51a94147e688fcb0.rlib --extern itertools=/build/source/target/release/deps/libitertools-85a34809803e8645.rlib --extern log=/build/source/target/release/deps/liblog-00e79c109187d608.rlib --extern rand=/build/source/target/release/deps/librand-b4ec077ffccfc21e.rlib --extern rustc_simple_version=/build/source/target/release/deps/librustc_simple_version-0ab514d1c808ff69.rlib --extern soroban_synth_wasm=/build/source/target/release/deps/libsoroban_synth_wasm-3af6b081b4064443.rlib --extern soroban_test_wasms=/build/source/target/release/deps/libsoroban_test_wasms-c159641b1cf08a59.rlib --extern stellar_quorum_analyzer=/build/source/target/release/deps/libstellar_quorum_analyzer-07bc26034faaebfd.rlib --extern soroban_env_host_p21=/build/source/src/rust/soroban/p21/target/release/libsoroban_env_host.rlib --extern soroban_env_host_p22=/build/source/src/rust/soroban/p22/target/release/libsoroban_env_host.rlib --extern soroban_env_host_p23=/build/source/src/rust/soroban/p23/target/release/libsoroban_env_host.rlib --extern soroban_env_host_p24=/build/source/src/rust/soroban/p24/target/release/libsoroban_env_host.rlib --extern soroban_env_host_p25=/build/source/src/rust/soroban/p25/target/release/libsoroban_env_host.rlib --extern soroban_env_host_p26=/build/source/src/rust/soroban/p26/target/release/libsoroban_env_host.rlib -L dependency=/build/source/src/rust/soroban/p21/target/release/deps -L dependency=/build/source/src/rust/soroban/p22/target/release/deps -L dependency=/build/source/src/rust/soroban/p23/target/release/deps -L dependency=/build/source/src/rust/soroban/p24/target/release/deps -L dependency=/build/source/src/rust/soroban/p25/target/release/deps -L dependency=/build/source/src/rust/soroban/p26/target/release/deps -Cmetadata=96a38dd7a0fb14ada4700f42ca68a0bbcdea27358bc13fa96e7c295d770d387d -L native=/build/source/target/release/build/cxx-9da33d9e87e47194/out -L native=/build/source/target/release/build/link-cplusplus-173265880d1a184e/out` (signal: 9, SIGKILL: kill)
make[3]: *** [Makefile:6837: ../target/release/librust_stellar_core.a] Error 101
make[3]: Leaving directory &#x27;/build/source/src&#x27;
make[2]: *** [Makefile:3782: all] Error 2
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:716: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:529: all] Error 2</pre>

---

stellar-core
<pre>https://cache.numtide.com/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://cache.nixos.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://khanelinix.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://khanelivim.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://nix-community.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://niri.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://nixpkgs-unfree.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
https://numtide.cachix.org/ihw46qn21r56n39qd0ac70vajr0fxbcm.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/ig9r07iq5l6m3dfn4l7bfsw95hvscr15-source
source root is source
Executing cargoSetupPostUnpackHook</pre>
