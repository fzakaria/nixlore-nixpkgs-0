From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclone-scheme: 0.34.0 -> 0.36.0
Date: Mon, 15 Sep 2025 09:22:30 +0000
Message-ID: <443104.c3291210710@nixpkgs.nixlore.dev>
In-Reply-To: <443104@nixpkgs.nixlore.dev>
References: <443104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443104#issuecomment-3291210710
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443104`
Commit: `f366860da2788349c3791a33cdb882be9f510fc7`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cyclone-scheme

---

Error logs: `aarch64-darwin`

cyclone-scheme
<pre>a - bn_s_mp_mul_high_digs_fast.o
a - bn_s_mp_prime_is_divisible.o
a - bn_s_mp_rand_jenkins.o
a - bn_s_mp_rand_platform.o
a - bn_s_mp_reverse.o
a - bn_s_mp_sqr.o
a - bn_s_mp_sqr_fast.o
a - bn_s_mp_sub.o
a - bn_s_mp_toom_mul.o
a - bn_s_mp_toom_sqr.o
ranlib libcyclonebn.a
make[1]: Leaving directory '/private/tmp/nix-build-cyclone-0.36.0.drv-0/source/third-party/libtommath-1.2.0'
libtool -static -o libcyclone.a runtime.o gc.o ffi.o mstreams.o hashset.o libcyclonebn.a
cyclone -I . -CLNK '-L.' cyclone.scm
Error: Invalid type: expected string, found :
Cyc_display: bad tag x=112
Error: Unable to compile library:
(scheme base)

make: *** [Makefile:184: cyclone] Error 1</pre>
