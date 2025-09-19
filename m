From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_110{,-bin}: 1.10.9 -> 1.10.10
Date: Fri, 19 Sep 2025 17:46:01 +0000
Message-ID: <443877.c3313178277@nixpkgs.nixlore.dev>
In-Reply-To: <443877@nixpkgs.nixlore.dev>
References: <443877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443877#issuecomment-3313178277
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443877`
Commit: `1e99817c08d832e7c246d3efa12aef2a9ba3af34`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- julia_110

  :white_check_mark: 1 package built:

- julia-lts (julia-lts-bin, julia_110-bin)

---

Error logs: `x86_64-linux`

julia_110
<pre>-- Installing: /build/julia-1.10.10/usr/lib/pkgconfig/SPQR.pc
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/aorrlsh2_n.asm to mpn/addlsh2_n.asm
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/aorrlsh2_n.asm to mpn/rsblsh2_n.asm
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/k8/aorrlsh_n.asm to mpn/addlsh_n.asm
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/k8/aorrlsh_n.asm to mpn/rsblsh_n.asm
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/generic/add_n_sub_n.c to mpn/add_n_sub_n.c
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/addaddmul_1msb0.asm to mpn/addaddmul_1msb0.asm
config.status: linking /build/julia-1.10.10/deps/srccache/gmp-6.2.1/mpn/x86_64/k8/gmp-mparam.h to gmp-mparam.h
config.status: executing libtool commands
configure: summary of build options:

  Version:           GNU MP 6.2.1
  Host type:         x86_64-unknown-linux-gnu
  ABI:               64
  Install prefix:    /build/julia-1.10.10/usr
  Compiler:          gcc -m64
  Static libraries:  no
  Shared libraries:  yes

make: *** [Makefile:79: julia-deps] Error 2</pre>
