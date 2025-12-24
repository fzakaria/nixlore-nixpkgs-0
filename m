From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: 2.7.0 -> 2.8.0
Date: Wed, 24 Dec 2025 03:47:35 +0000
Message-ID: <473757.c3688571079@nixpkgs.nixlore.dev>
In-Reply-To: <473757@nixpkgs.nixlore.dev>
References: <473757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473757#issuecomment-3688571079
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473757  -a nixd.passthru.tests.version -a nixt.passthru.tests.pkg-config -a nixf.passthru.tests.pkg-config`
Commit: [`de77116175760783bffea72a32904c4a4c872b7a`](https://github.com/NixOS/nixpkgs/commit/de77116175760783bffea72a32904c4a4c872b7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de77116175760783bffea72a32904c4a4c872b7a..pull/473757/head))
Merge: [`1540ab308a14fa113d6cc9e038e462f6ae9ca11c`](https://github.com/NixOS/nixpkgs/commit/1540ab308a14fa113d6cc9e038e462f6ae9ca11c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20477458658

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6k8km4ynk9bchwxglhsp2rfm5dpx38d6-nixt-2.8.0 \
  /nix/store/q4vpwjxkwgh58qaf97icqh6cn7lpw24c-nixt-2.8.0-dev \
  /nix/store/l7r37rdwf0sywxmxlv60ncjdxbdxx6pp-check-pkg-config-nixt
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3asf1bl01zlj3k8v1i15fapjvlijs5c1-nixt-2.8.0 \
  /nix/store/fhrl7321bfyad90i9absd8y8zdh7c5v0-nixt-2.8.0-dev \
  /nix/store/1ay9chci8rylcd8nmvvyic788rwcz389-check-pkg-config-nixt
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473757-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1h0ph44w809p4flpi7ip0h0q7dy210ai-nixt-2.8.0 \
  /nix/store/5myxp0rx7kwg2my83fnbm4lymiz5mr9f-nixt-2.8.0-dev \
  /nix/store/yzcc2sx5lb9r79467fhnim7bc8mbznrb-check-pkg-config-nixt
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a3zrsciajs8xm6qhww6rgs638f96gz3w-nixt-2.8.0 \
  /nix/store/rm9czc9bg4rn3nkgbj4hsn85pzvidw1n-nixt-2.8.0-dev \
  /nix/store/h61n26xnp79w48231dh7dx07as1fr25f-check-pkg-config-nixt
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config

  :white_check_mark: 3 packages built:

- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---

Error logs: `x86_64-linux`

nixf
<pre>Version: 1.9.1
Source dir: /build/source/libnixf
Build dir: /build/source/libnixf/build
Build type: native build
Project name: nixf
Project version: 2.8.0
C compiler for the host machine: gcc (gcc 14.3.0 &quot;gcc (GCC) 14.3.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 &quot;g++ (GCC) 14.3.0&quot;)
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency nix-expr found: NO (tried pkgconfig)

meson.build:7:11: ERROR: Dependency &quot;nix-expr&quot; not found, tried pkgconfig

A full log can be found at /build/source/libnixf/build/meson-logs/meson-log.txt</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config

  :white_check_mark: 3 packages built:

- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---

Error logs: `aarch64-linux`

nixf
<pre>Version: 1.9.1
Source dir: /build/source/libnixf
Build dir: /build/source/libnixf/build
Build type: native build
Project name: nixf
Project version: 2.8.0
C compiler for the host machine: gcc (gcc 14.3.0 &quot;gcc (GCC) 14.3.0&quot;)
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 &quot;g++ (GCC) 14.3.0&quot;)
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/lbiigi8qbp7mzf1lpr7p982l1kyf01ql-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency nix-expr found: NO (tried pkgconfig)

meson.build:7:11: ERROR: Dependency &quot;nix-expr&quot; not found, tried pkgconfig

A full log can be found at /build/source/libnixf/build/meson-logs/meson-log.txt</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config

  :white_check_mark: 3 packages built:

- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---

Error logs: `x86_64-darwin`

nixf
<pre>Version: 1.9.1
Source dir: /nix/build/nix-4840-2887215500/source/libnixf
Build dir: /nix/build/nix-4840-2887215500/source/libnixf/build
Build type: native build
Project name: nixf
Project version: 2.8.0
C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/vknadizq0q5kffvx6y4379p9gdry9zq3-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency nix-expr found: NO (tried pkgconfig and framework)

meson.build:7:11: ERROR: Dependency &quot;nix-expr&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-4840-2887215500/source/libnixf/build/meson-logs/meson-log.txt</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- nixd
- nixd.passthru.tests.version
- nixf
- nixf-diagnose
- nixf.dev
- nixf.passthru.tests.pkg-config

  :white_check_mark: 3 packages built:

- nixt
- nixt.dev
- nixt.passthru.tests.pkg-config

---

Error logs: `aarch64-darwin`

nixf
<pre>Version: 1.9.1
Source dir: /nix/build/nix-8684-3133943669/source/libnixf
Build dir: /nix/build/nix-8684-3133943669/source/libnixf/build
Build type: native build
Project name: nixf
Project version: 2.8.0
C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/hygaaqwk9ylklp0ybwppqhw75nz8ya41-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency nix-expr found: NO (tried pkgconfig and framework)

meson.build:7:11: ERROR: Dependency &quot;nix-expr&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-8684-3133943669/source/libnixf/build/meson-logs/meson-log.txt</pre>
