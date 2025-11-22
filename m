From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: 2.0.23 -> 2.0.26
Date: Sat, 22 Nov 2025 03:56:19 +0000
Message-ID: <463913.c3565519768@nixpkgs.nixlore.dev>
In-Reply-To: <463913@nixpkgs.nixlore.dev>
References: <463913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463913#issuecomment-3565519768
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463913`
Commit: [`93442062257bc2e692f3359cd0acc040384462d1`](https://github.com/NixOS/nixpkgs/commit/93442062257bc2e692f3359cd0acc040384462d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93442062257bc2e692f3359cd0acc040384462d1..pull/463913/head))
Merge: [`6de39a5b92b8f3c33dc53823cf5b856ad4730a8f`](https://github.com/NixOS/nixpkgs/commit/6de39a5b92b8f3c33dc53823cf5b856ad4730a8f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19589451360

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463913-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4mj26l020vv7chlqrn2jfnq6i2jbsynv-asciidoctor-2.0.26 \
  /nix/store/0gg6kj2c0biggz74963ssck11dy4yhki-tsduck-3.40-4165
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463913-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x5avbh199wnzfb54wc1z4qzibqlxdw5c-asciidoctor-2.0.26 \
  /nix/store/phwl20fqq6vpc49iw9p3snhi1p7zc7xl-tsduck-3.40-4165
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463913-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/admlqawk7b2700vf9ihdr70yq19p42aa-asciidoctor-2.0.26
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463913-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/is658kdc3y9nl1h554maym4ccl8p4sn3-asciidoctor-2.0.26
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- asciidoctor-with-extensions
- tsduck

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---

Error logs: `x86_64-darwin`

tsduck
<pre>  [DEP] tsprofiling.cpp
  [DEP] tsmux.cpp
  [DEP] tsnet.cpp
make[2]: *** No rule to make target &#x27;/nix/build/nix-4840-3547683278/source/bin/release-x86_64-Mac-1763781312377/libtsduck.dylib&#x27;, needed by &#x27;/nix/build/nix-4840-3547683278/source/bin/release-x86_64-Mac-1763781312377/tsmux&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
  [CXX] tsmux.cpp
In file included from tsmux.cpp:12:
In file included from /nix/build/nix-4840-3547683278/source/src/libtsduck/plugins/apps/tsMuxer.h:15:
In file included from /nix/build/nix-4840-3547683278/source/src/libtsduck/plugins/infra/tsPluginEventHandlerRegistry.h:15:
In file included from /nix/build/nix-4840-3547683278/source/src/libtsduck/plugins/plugins/tsPlugin.h:18:
/nix/build/nix-4840-3547683278/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:371:26: error: bit-field &#x27;_pad1&#x27; of type &#x27;unsigned int&#x27; has a different storage size than the preceding bit-field (4 vs 1 bytes) and will not be packed under the Microsoft ABI [-Werror,-Wms-bitfield-padding]
  371 |         unsigned int     _pad1 : 4;             // Padding to next byte.
      |                          ^
/nix/build/nix-4840-3547683278/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:368:26: note: preceding bit-field &#x27;_nullified&#x27; declared here with type &#x27;bool&#x27;
  368 |         bool             _nullified : 1;        // Packet was explicitly turned into a null packet by a plugin.
      |                          ^
1 error generated.
make[2]: *** [../../Makefile.inc:66: /nix/build/nix-4840-3547683278/source/bin/release-x86_64-Mac-1763781312377/objs-utils/tsmux.o] Error 1
make[1]: *** [Makefile:14: default] Error 2
make: *** [Makefile:18: default] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tsduck

  :white_check_mark: 1 package built:

- asciidoctor-with-extensions

---

Error logs: `aarch64-darwin`

tsduck
<pre>  [DEP] tsprofiling.cpp
  [DEP] tsmux.cpp
  [DEP] tsnet.cpp
make[2]: *** No rule to make target &#x27;/nix/build/nix-4126-4288053823/source/bin/release-arm-Mac-1763781351656/libtsduck.dylib&#x27;, needed by &#x27;/nix/build/nix-4126-4288053823/source/bin/release-arm-Mac-1763781351656/tsmux&#x27;.  Stop.
make[2]: *** Waiting for unfinished jobs....
  [CXX] tsmux.cpp
In file included from tsmux.cpp:12:
In file included from /nix/build/nix-4126-4288053823/source/src/libtsduck/plugins/apps/tsMuxer.h:15:
In file included from /nix/build/nix-4126-4288053823/source/src/libtsduck/plugins/infra/tsPluginEventHandlerRegistry.h:15:
In file included from /nix/build/nix-4126-4288053823/source/src/libtsduck/plugins/plugins/tsPlugin.h:18:
/nix/build/nix-4126-4288053823/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:371:26: error: bit-field &#x27;_pad1&#x27; of type &#x27;unsigned int&#x27; has a different storage size than the preceding bit-field (4 vs 1 bytes) and will not be packed under the Microsoft ABI [-Werror,-Wms-bitfield-padding]
  371 |         unsigned int     _pad1 : 4;             // Padding to next byte.
      |                          ^
/nix/build/nix-4126-4288053823/source/src/libtsduck/dtv/transport/tsTSPacketMetadata.h:368:26: note: preceding bit-field &#x27;_nullified&#x27; declared here with type &#x27;bool&#x27;
  368 |         bool             _nullified : 1;        // Packet was explicitly turned into a null packet by a plugin.
      |                          ^
1 error generated.
make[2]: *** [../../Makefile.inc:66: /nix/build/nix-4126-4288053823/source/bin/release-arm-Mac-1763781351656/objs-utils/tsmux.o] Error 1
make[1]: *** [Makefile:14: default] Error 2
make: *** [Makefile:18: default] Error 2</pre>
