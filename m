From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cyanrip
Date: Sun, 30 Aug 2026 05:34:15 +0000
Message-ID: <557913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557913
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Create default.nix

```nix
{
  pkgs ? import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/e8be7818e19ada32105a8af937a6a473b38167ca.tar.gz") { },
}:

pkgs.cyanrip
```

2. Run `nix-build`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343477207

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7fnhvm17bf6dgfy6gqh21ldx3cprbp5p-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1 --libdir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/lib --libexecdir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/libexec --bindir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/bin --sbindir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/sbin --includedir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/include --mandir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/man --infodir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/info --localedir=/nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
[1mThe Meson build system[0m
Version: 1.10.2
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mcyanrip[0m
Project version: [1m0.9.3[0m
C compiler for the host machine: [1mgcc[0m (gcc 15.3.0 "gcc (GCC) 15.3.0")
C linker for the host machine: [1mgcc[0m ld.bfd 2.46
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/7fx93fz9c809w8yjxb0934zw6xcjis58-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mlibavcodec[0m found: [1;32mYES[0m [36m63.1.101[0m
Run-time dependency [1mlibavformat[0m found: [1;32mYES[0m [36m63.1.101[0m
Run-time dependency [1mlibswresample[0m found: [1;32mYES[0m [36m7.1.101[0m
Run-time dependency [1mlibavfilter[0m found: [1;32mYES[0m [36m12.1.101[0m
Run-time dependency [1mlibavutil[0m found: [1;32mYES[0m [36m61.1.101[0m
Run-time dependency [1mlibcdio[0m found: [1;32mYES[0m [36m2.3.0[0m
Run-time dependency [1mlibcdio_paranoia[0m found: [1;32mYES[0m [36m10.2+2.0.2[0m
Run-time dependency [1mlibmusicbrainz5[0m found: [1;32mYES[0m [36m5.1.0[0m
Run-time dependency [1mlibcurl[0m found: [1;32mYES[0m [36m8.21.0[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Library [1mm[0m found: [1;32mYES[0m
Configuring [1mconfig.h[0m using configuration
Build targets in project: [1m2[0m

cyanrip [36m0.9.3[0m

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/bin
    buildtype    : plain
    includedir   : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/include
    infodir      : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/info
    libdir       : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/lib
    libexecdir   : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/libexec
    localedir    : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/locale
    mandir       : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/share/man
    prefix       : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1
    sbindir      : /nix/store/vp72xy0sari00dykzr1cgjyhsimizwgr-cyanrip-0.9.3.1/sbin
    wrap_mode    : nodownload

Found ninja-1.13.2 at /nix/store/6ji6bq0si2j8ibdrxqgcmh1cw0wmdiyk-ninja-1.13.2/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32
[1/14] Compiling C object src/cyanrip.p/utils.c.o
[2/14] Generating src/version.c with a custom command
[3/14] Compiling C object src/cyanrip.p/meson-generated_.._version.c.o
[4/14] Compiling C object src/cyanrip.p/cyanrip_encode.c.o
FAILED: [code=1] src/cyanrip.p/cyanrip_encode.c.o 
gcc -Isrc/cyanrip.p -Isrc -I../src -I/nix/store/s18983xaf7vhc50wz27xd4dwi4lq0ixv-ffmpeg-headless-9.0.1-dev/include -I/nix/store/xzhxx9bzvwzf81j7mp3n6xlpjzcx2y5c-libcdio-2.3.0-dev/include -I/nix/store/z8z32zsdziq8b2qkmdm285spbbga1alp-libcdio-paranoia-2.0.2/include -I/nix/store/fjvvg1flcijyirrn698zhm1pzwp2067x-libmusicbrainz-5.1.0-unstable-2025-07-12/include -I/nix/store/pnmnw633qab0glfm2nzks09fxl4dy2pn-curl-8.21.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c99 -D_ISOC11_SOURCE -D_XOPEN_SOURCE=700 -U__STRICT_ANSI__ -Wundef -Wmissing-prototypes -Wshadow -Wparentheses -Wpointer-arith -Wno-pointer-sign -Werror=implicit-function-declaration -pthread -MD -MQ src/cyanrip.p/cyanrip_encode.c.o -MF src/cyanrip.p/cyanrip_encode.c.o.d -o src/cyanrip.p/cyanrip_encode.c.o -c ../src/cyanrip_encode.c
../src/cyanrip_encode.c: In function 'pick_codec_channel_layout':
../src/cyanrip_encode.c:144:15: error: 'AVCodec' has no member named 'ch_layouts'
  144 |     if (!codec->ch_layouts)
      |               ^~
../src/cyanrip_encode.c:149:19: error: 'AVCodec' has no member named 'ch_layouts'
  149 |         if (!codec->ch_layouts[i].nb_channels)
      |                   ^~
../src/cyanrip_encode.c:151:46: error: 'AVCodec' has no member named 'ch_layouts'
  151 |         if (!av_channel_layout_compare(&codec->ch_layouts[i], &ilayout))
      |                                              ^~
../src/cyanrip_encode.c:152:25: error: 'AVCodec' has no member named 'ch_layouts'
  152 |             return codec->ch_layouts[i];
      |                         ^~
../src/cyanrip_encode.c:160:19: error: 'AVCodec' has no member named 'ch_layouts'
  160 |         if (!codec->ch_layouts[i].nb_channels)
      |                   ^~
../src/cyanrip_encode.c:162:24: error: 'AVCodec' has no member named 'ch_layouts'
  162 |         int num = codec->ch_layouts[i].nb_channels;
      |                        ^~
../src/cyanrip_encode.c:165:32: error: 'AVCodec' has no member named 'ch_layouts'
  165 |             best_layout = codec->ch_layouts[i];
      |                                ^~
../src/cyanrip_encode.c:168:25: error: 'AVCodec' has no member named 'ch_layouts'
  168 |             return codec->ch_layouts[i];
      |                         ^~
../src/cyanrip_encode.c: In function 'pick_codec_sample_fmt':
../src/cyanrip_encode.c:190:15: error: 'AVCodec' has no member named 'sample_fmts'
  190 |     if (!codec->sample_fmts)
      |               ^~
../src/cyanrip_encode.c:195:18: error: 'AVCodec' has no member named 'sample_fmts'
  195 |         if (codec->sample_fmts[i] == AV_SAMPLE_FMT_NONE)
      |                  ^~
../src/cyanrip_encode.c:197:18: error: 'AVCodec' has no member named 'sample_fmts'
  197 |         if (codec->sample_fmts[i] == ifmt ||
      |                  ^~
../src/cyanrip_encode.c:198:18: error: 'AVCodec' has no member named 'sample_fmts'
  198 |             codec->sample_fmts[i] == ifmt_p)
      |                  ^~
../src/cyanrip_encode.c:199:25: error: 'AVCodec' has no member named 'sample_fmts'
  199 |             return codec->sample_fmts[i];
      |                         ^~
../src/cyanrip_encode.c:207:18: error: 'AVCodec' has no member named 'sample_fmts'
  207 |         if (codec->sample_fmts[i] == -1)
      |                  ^~
../src/cyanrip_encode.c:209:48: error: 'AVCodec' has no member named 'sample_fmts'
  209 |         int bps = av_get_bytes_per_sample(codec->sample_fmts[i]);
      |                                                ^~
../src/cyanrip_encode.c:212:32: error: 'AVCodec' has no member named 'sample_fmts'
  212 |             max_bps_fmt = codec->sample_fmts[i];
      |                                ^~
../src/cyanrip_encode.c:215:25: error: 'AVCodec' has no member named 'sample_fmts'
  215 |             return codec->sample_fmts[i];
      |                         ^~
../src/cyanrip_encode.c: In function 'pick_codec_sample_rate':
../src/cyanrip_encode.c:228:15: error: 'AVCodec' has no member named 'supported_samplerates'
  228 |     if (!codec->supported_samplerates)
      |               ^~
../src/cyanrip_encode.c:232:17: error: 'AVCodec' has no member named 'supported_samplerates'
  232 |     while (codec->supported_samplerates[++i] > 0);
      |                 ^~
../src/cyanrip_encode.c:235:22: error: 'AVCodec' has no member named 'supported_samplerates'
  235 |     memcpy(tmp, codec->supported_samplerates, i*sizeof(int));
      |                      ^~
../src/cyanrip_encode.c: In function 'init_filtering':
../src/cyanrip_encode.c:340:15: error: implicit declaration of function 'av_opt_set_int_list'; did you mean 'av_opt_set_int'? [-Wimplicit-function-declaration]
  340 |         ret = av_opt_set_int_list(s->buffersink_ctx, "sample_fmts",
      |               ^~~~~~~~~~~~~~~~~~~
      |               av_opt_set_int
[5/14] Compiling C object src/cyanrip.p/discid.c.o
[6/14] Compiling C object src/cyanrip.p/fifo_packet.c.o
[7/14] Compiling C object src/cyanrip.p/fifo_frame.c.o
[8/14] Compiling C object src/cyanrip.p/cue_writer.c.o
[9/14] Compiling C object src/cyanrip.p/accurip.c.o
[10/14] Compiling C object src/cyanrip.p/coverart.c.o
[11/14] Compiling C object src/cyanrip.p/musicbrainz.c.o
[12/14] Compiling C object src/cyanrip.p/cyanrip_log.c.o
[13/14] Compiling C object src/cyanrip.p/cyanrip_main.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260811.8e2eeb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/9h6jac2qzgapgwhn9pgdrgzni2zcg081-source`

### Notify maintainers

@vs49688

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557913
