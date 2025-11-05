From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clblas: fix build with cmake4, fix build on darwin
Date: Wed, 05 Nov 2025 23:56:19 +0000
Message-ID: <458760.c3494128543@nixpkgs.nixlore.dev>
In-Reply-To: <458760@nixpkgs.nixlore.dev>
References: <458760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458760#issuecomment-3494128543
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458760`
Commit: `41fbabea29bc3cf57afd4e9a0802abbeb7e61994`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clmagma

  :white_check_mark: 1 package built:

- clblas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clblas

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- clblas

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- clblas

---

Error logs: `x86_64-linux`

clmagma
<pre>make[1]: *** [Makefile:99: zlat2c.co] Error 1
make[1]: *** [Makefile:99: zlanhe.co] Error 1
make[1]: *** [Makefile:99: empty.co] Error 1
make[1]: *** [Makefile:99: zlaset.co] Error 1
make[1]: *** [Makefile:99: zswap.co] Error 1
make[1]: *** [Makefile:99: ztranspose_inplace.co] Error 1
make[1]: *** [Makefile:99: dznrm2.co] Error 1
make[1]: *** [Makefile:99: zlarfbx.co] Error 1
make[1]: *** [Makefile:99: zlarfgx-v2.co] Error 1
make[1]: *** [Makefile:99: clanhe.co] Error 1
make[1]: *** [Makefile:99: claswp.co] Error 1
make[1]: *** [Makefile:99: cswap.co] Error 1
make[1]: *** [Makefile:99: ctranspose_inplace.co] Error 1
make[1]: *** [Makefile:99: clacpy_cnjg.co] Error 1
make[1]: *** [Makefile:99: clarfbx.co] Error 1
make[1]: *** [Makefile:99: clarfx.co] Error 1
make[1]: *** [Makefile:99: ctranspose.co] Error 1
make[1]: *** [Makefile:99: cgemm_reduce.co] Error 1
make[1]: Leaving directory &#x27;/build/clmagma-1.3.0/clmagmablas&#x27;
make: *** [Makefile:22: libmagma] Error 2</pre>
