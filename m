From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: 2.2.10 -> 2.2.12
Date: Tue, 08 Sep 2026 13:58:21 +0000
Message-ID: <561255.c5586310996@nixpkgs.nixlore.dev>
In-Reply-To: <561255@nixpkgs.nixlore.dev>
References: <561255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561255#issuecomment-5586310996
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561255`
Commit: `c211f85a8d20f87df98c5c98fed92cfb336ca439`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- auto-editor

  :white_check_mark: 31 packages built:

- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nph
- promexplorer
- snekim
- swaycwd
- taskopen
- terminal-oscilloscope
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- auto-editor

  :white_check_mark: 23 packages built:

- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- promexplorer
- snekim
- taskopen
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

---

auto-editor
<pre>Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mutil@sdict.nim.c.o /build/nimcache/@mutil@sdict.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@plexbase.nim.c.o /build/nimcache/@plexbase.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@pstd@sprivate@sdecode_helpers.nim.c.o /build/nimcache/@pstd@sprivate@sdecode_helpers.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@pparsejson.nim.c.o /build/nimcache/@pparsejson.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@pjson.nim.c.o /build/nimcache/@pjson.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mutil@slang.nim.c.o /build/nimcache/@mutil@slang.nim.c [Exec]
Hint: gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c [Exec]
/build/nimcache/@mav.nim.c: In function &#x27;initEnCtx__ni_u65&#x27;:
/build/nimcache/@mav.nim.c:1519:36: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1519 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                                    ^
/build/nimcache/@mav.nim.c:1520:57: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1520 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                                         ^
/build/nimcache/@mav.nim.c: In function &#x27;addStream__ni_u3080&#x27;:
/build/nimcache/@mav.nim.c:1931:49: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1931 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                                 ^
Error: execution of an external program failed: &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6xpl6a9v2w12xch20jaaacbcrj3863h2-nim-unwrapped-2.2.12/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27;
build phase failed</pre>

---

auto-editor
<pre>CC: util/lang.nim
CC: av.nim
CC: media.nim
CC: cmds/completion.nim
CC: posix_utils.nim
CC: std/sysrand.nim
/nix/var/nix/builds/nix-31838-2242645975/nimcache/@mav.nim.c:1519:23: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1519 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                         ~~~~~~~~~~~ ^
/nix/var/nix/builds/nix-31838-2242645975/nimcache/@mav.nim.c:1520:44: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1520 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                              ~~~~~~~~~~~ ^
/nix/var/nix/builds/nix-31838-2242645975/nimcache/@mav.nim.c:1931:36: error: no member named &#x27;sample_fmts&#x27; in &#x27;struct AVCodec&#x27;
 1931 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                       ~~~~~~~~~~ ^
3 errors generated.
Error: execution of an external compiler program &#x27;clang -c -w -ferror-limit=3 -fno-strict-aliasing -pthread -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -O3   -I/nix/store/bwp1qwqp2xmsafimgfplwb3h4flw7d80-nim-unwrapped-2.2.12/nim/lib -I/nix/var/nix/builds/nix-31838-2242645975/source/src -o /nix/var/nix/builds/nix-31838-2242645975/nimcache/@mav.nim.c.o /nix/var/nix/builds/nix-31838-2242645975/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>
