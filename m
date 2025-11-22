From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xine-lib: 1.2.13-unstable-2024-06-29 -> 1.2.13-unstable-2025-11-03
Date: Sat, 22 Nov 2025 08:26:15 +0000
Message-ID: <463851.c3566086124@nixpkgs.nixlore.dev>
In-Reply-To: <463851@nixpkgs.nixlore.dev>
References: <463851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463851#issuecomment-3566086124
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, this unbreaks a few packages. Thanks! :)

dvdstyler also seems to suffer from ffmpeg 8 incompatibility, but that's a separate problem.

## `nixpkgs-review` result for [#463851](https://github.com/NixOS/nixpkgs/pull/463851)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463851`
Commit: [`37179bcb33660f29100810edc59ddc57b9b6811c`](https://github.com/NixOS/nixpkgs/commit/37179bcb33660f29100810edc59ddc57b9b6811c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37179bcb33660f29100810edc59ddc57b9b6811c..pull/463851/head))
Merge: [`26d2d5a2f7a197cb807110a5cce1ea87b6f51565`](https://github.com/NixOS/nixpkgs/commit/26d2d5a2f7a197cb807110a5cce1ea87b6f51565)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/19592537484

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dvdstyler

  :white_check_mark: 14 packages built:

- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- vdrPlugins.xineliboutput
- xine-lib
- xine-lib.dev
- xine-lib.man
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man

---

Error logs: `x86_64-linux`

dvdstyler
<pre>  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
mediaenc_ffmpeg.cpp:256:36: warning: &#x27;AVCodec::sample_fmts&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  256 |                         if (codec-&gt;sample_fmts[fIdx] == sample_fmt)
      |                                    ^~~~~~~~~~~
/nix/store/c2dqa8h34ablc8nm7gxlhs4y0b8m50jj-ffmpeg-8.0-dev/include/libavcodec/codec.h:204:32: note: declared here
  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
mediaenc_ffmpeg.cpp:256:36: warning: &#x27;AVCodec::sample_fmts&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  256 |                         if (codec-&gt;sample_fmts[fIdx] == sample_fmt)
      |                                    ^~~~~~~~~~~
/nix/store/c2dqa8h34ablc8nm7gxlhs4y0b8m50jj-ffmpeg-8.0-dev/include/libavcodec/codec.h:204:32: note: declared here
  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
make[2]: *** [Makefile:703: mediaenc_ffmpeg.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/DVDStyler-3.3b4/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/DVDStyler-3.3b4/src&#x27;
make: *** [Makefile:469: all-recursive] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dvdstyler

  :white_check_mark: 14 packages built:

- quodlibet-xine
- quodlibet-xine-full
- quodlibet-xine-full.dist
- quodlibet-xine-full.doc
- quodlibet-xine.dist
- quodlibet-xine.doc
- vdrPlugins.xineliboutput
- xine-lib
- xine-lib.dev
- xine-lib.man
- xine-ui
- xine-ui.dev
- xine-ui.lib
- xine-ui.man

---

Error logs: `aarch64-linux`

dvdstyler
<pre>  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
mediaenc_ffmpeg.cpp:256:36: warning: &#x27;AVCodec::sample_fmts&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  256 |                         if (codec-&gt;sample_fmts[fIdx] == sample_fmt)
      |                                    ^~~~~~~~~~~
/nix/store/1dkqz63fx3ivq057s6fp3wd012qr590z-ffmpeg-8.0-dev/include/libavcodec/codec.h:204:32: note: declared here
  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
mediaenc_ffmpeg.cpp:256:36: warning: &#x27;AVCodec::sample_fmts&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  256 |                         if (codec-&gt;sample_fmts[fIdx] == sample_fmt)
      |                                    ^~~~~~~~~~~
/nix/store/1dkqz63fx3ivq057s6fp3wd012qr590z-ffmpeg-8.0-dev/include/libavcodec/codec.h:204:32: note: declared here
  204 |     const enum AVSampleFormat *sample_fmts; ///&lt; @deprecated use avcodec_get_supported_config()
      |                                ^~~~~~~~~~~
make[2]: *** [Makefile:703: mediaenc_ffmpeg.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/build/DVDStyler-3.3b4/src&#x27;
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/DVDStyler-3.3b4/src&#x27;
make: *** [Makefile:469: all-recursive] Error 1</pre>
