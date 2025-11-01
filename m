From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone-scheme: fix cross compilation
Date: Sat, 01 Nov 2025 00:05:54 +0000
Message-ID: <457318.c3475268433@nixpkgs.nixlore.dev>
In-Reply-To: <457318@nixpkgs.nixlore.dev>
References: <457318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457318#issuecomment-3475268433
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457318 --package pkgsCross.aarch64-multiplatform.cyclone-scheme`
Commit: `b1e1468adc000430ff855ed3f2aab8c0a872665a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.cyclone-scheme

---

Error logs: `x86_64-linux`

pkgsCross.aarch64-multiplatform.cyclone-scheme
<pre>a - bn_s_mp_montgomery_reduce_fast.o
a - bn_s_mp_mul_digs.o
a - bn_s_mp_mul_digs_fast.o
a - bn_s_mp_mul_high_digs.o
a - bn_s_mp_mul_high_digs_fast.o
a - bn_s_mp_prime_is_divisible.o
a - bn_s_mp_rand_jenkins.o
a - bn_s_mp_rand_platform.o
a - bn_s_mp_reverse.o
a - bn_s_mp_sqr.o
a - bn_s_mp_sqr_fast.o
a - bn_s_mp_sub.o
a - bn_s_mp_toom_mul.o
a - bn_s_mp_toom_sqr.o
aarch64-unknown-linux-gnu-ranlib libcyclonebn.a
make[1]: Leaving directory &#x27;/build/source/third-party/libtommath-1.2.0&#x27;
aarch64-unknown-linux-gnu-ar rcs libcyclone.a runtime.o gc.o ffi.o mstreams.o hashset.o libcyclonebn.a
cyclone -I . -CLNK &#x27;-L.&#x27; cyclone.scm
/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash: line 1: /nix/store/hhn23mfpqjsdzq6q4h8czbw7kxyj2irk-cyclone-bootstrap-aarch64-unknown-linux-gnu-0.36.0/bin/cyclone: cannot execute binary file: Exec format error
make: *** [Makefile:184: cyclone] Error 126</pre>
