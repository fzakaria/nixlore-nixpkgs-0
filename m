From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.giflib: fix build
Date: Thu, 13 Aug 2026 20:44:19 +0000
Message-ID: <547234.c5286177205@nixpkgs.nixlore.dev>
In-Reply-To: <547234@nixpkgs.nixlore.dev>
References: <547234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547234#issuecomment-5286177205
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547234 --checkout base --package pkgsStatic.giflib`
Commit: `c19ea82edf35d4f88aabd8d3504fb679d11ee462`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsStatic.giflib

---

pkgsStatic.giflib
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash PREFIX=/nix/store/7w60mmd077yxrvaklbkx0ca08qn3qayq-giflib-static-x86_64-unknown-linux-musl-6.1.3
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o dgif_lib.o dgif_lib.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o egif_lib.o egif_lib.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o gifalloc.o gifalloc.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o gif_err.o gif_err.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o gif_font.o gif_font.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o gif_hash.o gif_hash.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o openbsd-reallocarray.o openbsd-reallocarray.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2   -c -o quantize.o quantize.c
x86_64-unknown-linux-musl-gcc -std=gnu99 -fPIC -Wall -O2  -shared  -Wl,-soname -Wl,libgif.so.7 -o libgif.so dgif_lib.o egif_lib.o gifalloc.o gif_err.o gif_font.o gif_hash.o openbsd-reallocarray.o quantize.o
/nix/store/ri6cwisd7vqmq148xhag76cvjj3wm5pf-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/k84xhl1ykbvrmi2ha27f2l1m4cafn9p3-x86_64-unknown-linux-musl-gcc-15.3.0/lib/gcc/x86_64-unknown-linux-musl/15.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__&#x27; can not be used when making a shared object
/nix/store/ri6cwisd7vqmq148xhag76cvjj3wm5pf-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: failed to set dynamic section sizes: bad value
collect2: error: ld returned 1 exit status
make: *** [Makefile:128: libgif.so] Error 1</pre>
