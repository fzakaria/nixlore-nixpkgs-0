From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbladerf: rename from libbladeRF, enable structuredAttrs & strictDeps
Date: Mon, 09 Feb 2026 04:33:33 +0000
Message-ID: <488485.c3869239208@nixpkgs.nixlore.dev>
In-Reply-To: <488485@nixpkgs.nixlore.dev>
References: <488485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488485#issuecomment-3869239208
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488485`
Commit: `03560e9ed7c7fa66eeef17ba46b9092e04d6522e`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- dump1090-fa

  :white_check_mark: 33 packages built:

- abracadabra
- cubicsdr
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- libbladerf
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapybladerf
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- trunk-recorder
- urh
- urh.dist
- welle-io

---

Error logs: `x86_64-linux`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
Building with:
  Version string:   10.2
  Architecture:     x86_64
  DSP mix:          x86
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/ddwqrs4hxxrwmggjp5v8nvhfb071w0pa-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/9camhi43x3zcc2w9xqqq2xnyxcffrch4-libbladerf-2025.10/include/ -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include/libhackrf -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/60v7nwvpph78sfmqb51wxzj5x9wmgksv-limesuite-23.11.0/include -I/nix/store/z1cjr4mflwsydxjgqnkyasf8pzs1d9gh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/ddwqrs4hxxrwmggjp5v8nvhfb071w0pa-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/9camhi43x3zcc2w9xqqq2xnyxcffrch4-libbladerf-2025.10/include/ -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include/libhackrf -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/60v7nwvpph78sfmqb51wxzj5x9wmgksv-limesuite-23.11.0/include -I/nix/store/z1cjr4mflwsydxjgqnkyasf8pzs1d9gh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/ddwqrs4hxxrwmggjp5v8nvhfb071w0pa-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/9camhi43x3zcc2w9xqqq2xnyxcffrch4-libbladerf-2025.10/include/ -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include -I/nix/store/9lhk4ii7zspip3d81cd8ii30wfcs17i8-hackrf-2024.02.1/include/libhackrf -I/nix/store/kbin0714jdahqd917p6cpdflwbynibg8-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/60v7nwvpph78sfmqb51wxzj5x9wmgksv-limesuite-23.11.0/include -I/nix/store/z1cjr4mflwsydxjgqnkyasf8pzs1d9gh-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Werror=unterminated-string-initialization8;;]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>
