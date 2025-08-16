From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: init at unstable-2021-02-06
Date: Sat, 16 Aug 2025 22:39:00 +0000
Message-ID: <433974.c3193945359@nixpkgs.nixlore.dev>
In-Reply-To: <433974@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974#issuecomment-3193945359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433974`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17013570161

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsprw87hrclvcw30pfk1nj8f49bm3snb-dmsdos-unstable-2021-02-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dmsdos

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dmsdos

---

Error logs: `x86_64-darwin`

dmsdos
<pre>[  9%] Building C object CMakeFiles/dmsdos.dir/src/lib_interface.c.o
[ 13%] Building C object CMakeFiles/dmsdos.dir/src/dblspace_dec.c.o
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3549-2490609613/source/src/lib_interface.c:31:10: fatal error: 'malloc.h' file not found
   31 | #include <malloc.h>
      |          ^~~~~~~~~~
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3549-2490609613/source/src/dblspace_interface.c:34:10: fatal error: 'malloc.h' file not found
   34 | # include<malloc.h>
      |          ^~~~~~~~~~
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3549-2490609613/source/src/dblspace_dec.c:33:9: fatal error: 'malloc.h' file not found
   33 | #include<malloc.h>
      |         ^~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:91: CMakeFiles/dmsdos.dir/src/dblspace_interface.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:104: CMakeFiles/dmsdos.dir/src/dblspace_dec.c.o] Error 1
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:78: CMakeFiles/dmsdos.dir/src/lib_interface.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:102: CMakeFiles/dmsdos.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dmsdos

---

Error logs: `aarch64-darwin`

dmsdos
<pre>[ 13%] Building C object CMakeFiles/dmsdos.dir/src/lib_interface.c.o
[ 13%] Building C object CMakeFiles/dmsdos.dir/src/dblspace_interface.c.o
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3689-1232850209/source/src/lib_interface.c:31:10: fatal error: 'malloc.h' file not found
   31 | #include <malloc.h>
      |          ^~~~~~~~~~
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3689-1232850209/source/src/dblspace_dec.c:33:9: fatal error: 'malloc.h' file not found
   33 | #include<malloc.h>
      |         ^~~~~~~~~~
/nix/build/nix-build-dmsdos-unstable-2021-02-06.drv-3689-1232850209/source/src/dblspace_interface.c:34:10: fatal error: 'malloc.h' file not found
   34 | # include<malloc.h>
      |          ^~~~~~~~~~
1 error generated.
1 error generated.
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:104: CMakeFiles/dmsdos.dir/src/dblspace_dec.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:91: CMakeFiles/dmsdos.dir/src/dblspace_interface.c.o] Error 1
1 error generated.
make[2]: *** [CMakeFiles/dmsdos.dir/build.make:78: CMakeFiles/dmsdos.dir/src/lib_interface.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:102: CMakeFiles/dmsdos.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
