From: "YTG1234" <YTG1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jellyfin-ffmpeg
Date: Tue, 27 Oct 2026 21:17:03 +0000
Message-ID: <579796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579796
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

This is on `aarch64-darwin`. Only need to try to build the package, using e.g.
```shell
$ nix-build 'https://github.com/NixOS/nixpkgs/archive/3ec636362e1816bc2f0888fa0fa2c69f1bc9e504.tar.gz' --attr jellyfin-ffmpeg
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/unstable/jellyfin-ffmpeg.aarch64-darwin

### Relevant log output
```console
...
CC	libavfilter/opencl.o
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:8:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cstddef:40:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/avgblur.c
OPENCL	libavfilter/opencl/bwdif.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:9:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/iosfwd:121:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:10:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/limits:118:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:10:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/limits:524:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/type_traits:562:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:11:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/stdexcept:295:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/exception:84:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__exception/exception_ptr.h:20:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/typeinfo:69:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:11:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/stdexcept:295:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/exception:88:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:11:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/stdexcept:295:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/exception:97:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/new:112:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:592:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__algorithm/max.h:16:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/initializer_list:50:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/colorkey.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:618:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__memory_resource/polymorphic_allocator.h:22:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/tuple:273:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:618:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__memory_resource/polymorphic_allocator.h:22:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/tuple:278:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/compare:171:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/cmath:328:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/colorspace_common.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:618:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__memory_resource/polymorphic_allocator.h:22:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/tuple:1443:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/utility:286:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:246:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/convolution.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2041:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2057:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/atomic:605:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__atomic/aliases.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__atomic/atomic.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__atomic/atomic_sync.h:15:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/__chrono/duration.h:21:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/ratio:91:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mIn file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2057:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/atomic:617:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/deshake.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2062:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/iterator:732:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/neighbor.c
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from OPENCL	libavfilter/opencl/overlay.c
/nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2062:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/iterator:745:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/variant:274:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mOPENCL	libavfilter/opencl/nlmeans.c
OPENCL	libavfilter/opencl/pad.c
OPENCL	libavfilter/opencl/scale.c
OPENCL	libavfilter/opencl/remap.c
OPENCL	libavfilter/opencl/tonemap.c
OPENCL	libavfilter/opencl/transpose.c
OPENCL	libavfilter/opencl/unsharp.c
OPENCL	libavfilter/opencl/xfade.c
OPENCL	libavfilter/opencl/yadif.c
CC	libavfilter/palette.o
CC	libavfilter/psnr.o
CC	libavfilter/perlin.o
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:654:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string_view:951:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/algorithm:2063:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/memory:981:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mCC	libavfilter/pthread.o
CC	libavfilter/qp_table.o
In file included from libavfilter/ocio_wrapper.cpp:22:
In file included from /nix/store/lgsw3gwh56ksv9f29z61413g6i6j1pyr-opencolorio-2.5.2/include/OpenColorIO/OpenColorIO.h:12:
In file included from /nix/store/x1x1gm4vkysqvi93wndbzskipgqy0nc0-libcxx-21.1.6+apple-sdk-26.5/include/c++/v1/string:655:
[1m./version:1:1: [0m[0;1;31merror: [0m[1mexpected unqualified-id[0m
    1 | [0;32m8.1.3[0m
      | [0;1;32m^
[0mCC	libavfilter/qrencode.o
CC	libavfilter/scale_eval.o
CC	libavfilter/scene_sad.o
[0;1;31mfatal error: [0m[1mtoo many errors emitted, stopping now [-ferror-limit=][0m
CC	libavfilter/setpts.o
CC	libavfilter/settb.o
CC	libavfilter/split.o
CC	libavfilter/src_avsynctest.o
CC	libavfilter/src_movie.o
CC	libavfilter/textutils.o
CC	libavfilter/transform.o
CC	libavfilter/trim.o
CC	libavfilter/vaf_spectrumsynth.o
CC	libavfilter/version.o
CC	libavfilter/vf_addroi.o
CC	libavfilter/vf_alphamerge.o
CC	libavfilter/vf_amplify.o
CC	libavfilter/vf_aspect.o
CC	libavfilter/vf_atadenoise.o
CC	libavfilter/vf_avgblur.o
CC	libavfilter/vf_avgblur_opencl.o
CC	libavfilter/vf_backgroundkey.o
20 errors generated.
make: *** [ffbuild/common.mak:95: libavfilter/ocio_wrapper.o] Error 1
make: *** Waiting for unfinished jobs....
```
### Additional context

GitHub complained that the log was too long, so I truncated it to the first error. The full log can be viewed on Hydra.

`jellyfin-ffmpeg` is a dependency of `jellyfin`.

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.8.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: aarch64-darwin
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/<username>/.config/nix/nix.conf:/Users/<username>/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/<username>/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1phn7b1smb3g9jqz7v39q13wlyji2msz-lix-2.91.1/share`
 - nixpkgs: `/nix/store/0sz56kl87sha5q7lc4fb4vxjlwj45awf-source`
 ```
### Notify maintainers

@dotlambda @justinas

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
GitHub: https://github.com/NixOS/nixpkgs/issues/579796
