From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.python3.pkgs.charset-normalizer: fix build
Date: Wed, 12 Aug 2026 16:41:20 +0000
Message-ID: <548152.c5269682936@nixpkgs.nixlore.dev>
In-Reply-To: <548152@nixpkgs.nixlore.dev>
References: <548152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548152#issuecomment-5269682936
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548152 --checkout base --package pkgsStatic.python3.pkgs.charset-normalizer`
Commit: `d09f4265c8ff7f60e945fb39135e30a48e2773d8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pkgsStatic.python3.pkgs.charset-normalizer
- pkgsStatic.python3.pkgs.charset-normalizer.dist (pkgsStatic.python3.pkgs.charset-normalizer.dist.dist)

---

Error logs: `x86_64-linux`

pkgsStatic.python3.pkgs.charset-normalizer
<pre>reading manifest file &#x27;src/charset_normalizer.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
warning: no previously-included files matching &#x27;*&#x27; found under directory &#x27;.github&#x27;
warning: no previously-included files matching &#x27;*&#x27; found under directory &#x27;__pycache__&#x27;
warning: no previously-included files matching &#x27;*.pyc&#x27; found anywhere in distribution
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;src/charset_normalizer.egg-info/SOURCES.txt&#x27;
copying src/charset_normalizer/py.typed -&gt; build/lib.linux-x86_64-cpython-314/charset_normalizer
running build_ext
building &#x27;ada92cb5d92a588d1b93__mypyc&#x27; extension
creating build/temp.linux-x86_64-cpython-314/build
x86_64-unknown-linux-musl-gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/n17ph4fyhapgnfrf9h8s3sgn06h7kwq2-python3.14-mypy-2.1.0/lib/python3.14/site-packages/mypyc/lib-rt -Ibuild -I/nix/store/2jm78y6hnpcxpdha0lap13g8q2l2f0li-python3-static-x86_64-unknown-linux-musl-3.14.7/include/python3.14 -c build/__native_ada92cb5d92a588d1b93.c -o build/temp.linux-x86_64-cpython-314/build/__native_ada92cb5d92a588d1b93.o -O3 -g0 -Werror -Wno-unused-function -Wno-unused-label -Wno-unreachable-code -Wno-unused-variable -Wno-unused-command-line-argument -Wno-unknown-warning-option -Wno-unused-but-set-variable -Wno-ignored-optimization-argument -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow -Wno-cpp -Wno-array-bounds -Wno-stringop-overread -Wno-stringop-overflow
x86_64-unknown-linux-musl-gcc -shared -static -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-static-x86_64-unknown-linux-musl-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-static-x86_64-unknown-linux-musl-3.7.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-static-x86_64-unknown-linux-musl-2.42.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-static-x86_64-unknown-linux-musl-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-static-x86_64-unknown-linux-musl-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-static-x86_64-unknown-linux-musl-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-static-x86_64-unknown-linux-musl-3.6.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-static-x86_64-unknown-linux-musl-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-static-x86_64-unknown-linux-musl-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-static-x86_64-unknown-linux-musl-2.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-static-x86_64-unknown-linux-musl-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-static-x86_64-unknown-linux-musl-5.87/lib -L/nix/store/yydsxjf7ld784ss0iym8vvw715s8jsr2-tzdata-static-x86_64-unknown-linux-musl-2026c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-static-x86_64-unknown-linux-musl-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-static-x86_64-unknown-linux-musl-8.3p3/lib build/temp.linux-x86_64-cpython-314/build/__native_ada92cb5d92a588d1b93.o -lm -o build/lib.linux-x86_64-cpython-314/ada92cb5d92a588d1b93__mypyc.cpython-314-x86_64-linux-musl.so
/nix/store/ri6cwisd7vqmq148xhag76cvjj3wm5pf-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/k84xhl1ykbvrmi2ha27f2l1m4cafn9p3-x86_64-unknown-linux-musl-gcc-15.3.0/lib/gcc/x86_64-unknown-linux-musl/15.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__&#x27; can not be used when making a shared object
/nix/store/ri6cwisd7vqmq148xhag76cvjj3wm5pf-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
error: command &#x27;/nix/store/p0yin7rmmi7c70l8yh87gg36zs7d83al-x86_64-unknown-linux-musl-gcc-wrapper-15.3.0/bin/x86_64-unknown-linux-musl-gcc&#x27; failed with exit code 1

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
