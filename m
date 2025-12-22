From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limesuite: include upstream patch for gcc 15
Date: Mon, 22 Dec 2025 01:12:51 +0000
Message-ID: <473080.c3679896129@nixpkgs.nixlore.dev>
In-Reply-To: <473080@nixpkgs.nixlore.dev>
References: <473080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473080#issuecomment-3679896129
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473080`
Commit: `69247eec82efd2b1a8fa15d298f8789e8a35219c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- dump1090-fa
- trunk-recorder

  :white_check_mark: 34 packages built:

- abracadabra
- cubicsdr
- dumphfdl
- gnss-sdr
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- indi-3rdparty.indi-limesdr
- indi-full
- indi-full-nonfree
- kstars
- limesuite
- limesuiteWithGui
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- urh
- urh.dist
- welle-io

---

Error logs: `x86_64-linux`

dump1090-fa
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
Building with:
  Version string:   10.2
  Architecture:     x86_64
  DSP mix:          x86
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/p44rgkzypdajm7g54swc8m1xzicrl7y8-rtl-sdr-blog-1.3.5/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/86qb24wwjg1c56cadwqy3r83qw3pv5qf-limesuite-23.11.0/include -I/nix/store/c2g0pciqqx6pjb7bkska3w8sd0zbjppj-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/p44rgkzypdajm7g54swc8m1xzicrl7y8-rtl-sdr-blog-1.3.5/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/86qb24wwjg1c56cadwqy3r83qw3pv5qf-limesuite-23.11.0/include -I/nix/store/c2g0pciqqx6pjb7bkska3w8sd0zbjppj-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/p44rgkzypdajm7g54swc8m1xzicrl7y8-rtl-sdr-blog-1.3.5/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/86qb24wwjg1c56cadwqy3r83qw3pv5qf-limesuite-23.11.0/include -I/nix/store/c2g0pciqqx6pjb7bkska3w8sd0zbjppj-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Werror=unterminated-string-initialization8;;]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>

Both failures seem unrelated. `dump1090-fa` has its own compiler warnings and `trunk-recorder` is [failing on master](https://hydra.nixos.org/job/nixpkgs/unstable/trunk-recorder.x86_64-linux).
