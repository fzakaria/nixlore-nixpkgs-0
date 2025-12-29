From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax-utils: 1.3.8 -> 1.3.10
Date: Mon, 29 Dec 2025 22:34:32 +0000
Message-ID: <464821.c3697680608@nixpkgs.nixlore.dev>
In-Reply-To: <464821@nixpkgs.nixlore.dev>
References: <464821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464821#issuecomment-3697680608
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464821`
Commit: [`6622dc0f4719f0fa321cf61e519bc2e130a89f32`](https://github.com/NixOS/nixpkgs/commit/6622dc0f4719f0fa321cf61e519bc2e130a89f32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6622dc0f4719f0fa321cf61e519bc2e130a89f32..pull/464821/head))
Merge: [`243a860d20a0a2cf2a3a9ab15d4936b5fd5f23a9`](https://github.com/NixOS/nixpkgs/commit/243a860d20a0a2cf2a3a9ab15d4936b5fd5f23a9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20584047097

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464821-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0frlhzjbs02jnnhyhm6x3sw4kfscf4n3-pax-utils-1.3.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464821-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2911ybhgprfp0z3mqsrpl541y5ghv3pn-pax-utils-1.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pax-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pax-utils

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pax-utils

---

Error logs: `x86_64-darwin`

pax-utils
<pre>[20/33] Compiling C object dumpelf.fuzz.p/xfuncs.c.o
[21/33] Compiling C object dumpelf.fuzz.p/paxldso.c.o
[22/33] Compiling C object dumpelf.fuzz.p/paxelf.c.o
[23/33] Compiling C object dumpelf.fuzz.p/dumpelf.c.o
[24/33] Compiling C object fuzz-ar.p/paxinc.c.o
[25/33] Compiling C object fuzz-ar.p/security.c.o
[26/33] Compiling C object fuzz-ar.p/xfuncs.c.o
[27/33] Compiling C object fuzz-ar.p/fuzz-ar.c.o
FAILED: [code=1] fuzz-ar.p/fuzz-ar.c.o
clang -Ifuzz-ar.p -I. -I.. -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=gnu11 -DWANT_SECCOMP -DINCLUDE_GENERATE_VERSION_H &#x27;-DVERSION=&quot;1.3.10&quot;&#x27; -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -g3 -ggdb -fsanitize=fuzzer -fsanitize-coverage=edge -DPAX_UTILS_LIBFUZZ=1 -MD -MQ fuzz-ar.p/fuzz-ar.c.o -MF fuzz-ar.p/fuzz-ar.c.o.d -o fuzz-ar.p/fuzz-ar.c.o -c ../fuzz-ar.c
../fuzz-ar.c:18:7: error: call to undeclared function &#x27;memfd_create&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   18 |         fd = memfd_create(&quot;fuzz-input.a&quot;, MFD_CLOEXEC);
      |              ^
../fuzz-ar.c:18:36: error: use of undeclared identifier &#x27;MFD_CLOEXEC&#x27;
   18 |         fd = memfd_create(&quot;fuzz-input.a&quot;, MFD_CLOEXEC);
      |                                           ^~~~~~~~~~~
2 errors generated.
[28/33] Linking target pspax
[29/33] Linking target scanelf
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pax-utils

---

Error logs: `aarch64-darwin`

pax-utils
<pre>[19/33] Compiling C object dumpelf.fuzz.p/xfuncs.c.o
[20/33] Compiling C object dumpelf.fuzz.p/paxldso.c.o
[21/33] Compiling C object scanelf.p/scanelf.c.o
[22/33] Compiling C object dumpelf.fuzz.p/paxelf.c.o
[23/33] Compiling C object fuzz-ar.p/security.c.o
[24/33] Compiling C object fuzz-ar.p/paxinc.c.o
[25/33] Compiling C object fuzz-ar.p/xfuncs.c.o
[26/33] Compiling C object fuzz-ar.p/fuzz-ar.c.o
FAILED: [code=1] fuzz-ar.p/fuzz-ar.c.o
clang -Ifuzz-ar.p -I. -I.. -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -std=gnu11 -DWANT_SECCOMP -DINCLUDE_GENERATE_VERSION_H &#x27;-DVERSION=&quot;1.3.10&quot;&#x27; -D_GNU_SOURCE -D_FILE_OFFSET_BITS=64 -g3 -ggdb -fsanitize=fuzzer -fsanitize-coverage=edge -DPAX_UTILS_LIBFUZZ=1 -MD -MQ fuzz-ar.p/fuzz-ar.c.o -MF fuzz-ar.p/fuzz-ar.c.o.d -o fuzz-ar.p/fuzz-ar.c.o -c ../fuzz-ar.c
../fuzz-ar.c:18:7: error: call to undeclared function &#x27;memfd_create&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   18 |         fd = memfd_create(&quot;fuzz-input.a&quot;, MFD_CLOEXEC);
      |              ^
../fuzz-ar.c:18:36: error: use of undeclared identifier &#x27;MFD_CLOEXEC&#x27;
   18 |         fd = memfd_create(&quot;fuzz-input.a&quot;, MFD_CLOEXEC);
      |                                           ^~~~~~~~~~~
2 errors generated.
[27/33] Compiling C object dumpelf.fuzz.p/dumpelf.c.o
[28/33] Linking target pspax
ninja: build stopped: subcommand failed.</pre>
