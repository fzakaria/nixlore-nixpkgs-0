From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uhd: fix Darwin build (fixes also Gnuradio build)
Date: Tue, 20 Jan 2026 18:14:03 +0000
Message-ID: <481933.c3774288451@nixpkgs.nixlore.dev>
In-Reply-To: <481933@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933#issuecomment-3774288451
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481933`
Commit: `e29b1261d02e4ed95636d4f57ed6e107e90417d2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dump1090-fa

  :white_check_mark: 40 packages built:

- abracadabra
- cubicsdr
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- srsran.dev
- suscan
- trunk-recorder
- uhd
- uhd.dev
- uhdMinimal
- uhdMinimal.dev
- welle-io

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dump1090-fa

  :white_check_mark: 39 packages built:

- abracadabra
- cubicsdr
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.gr-difi
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inspectrum
- openwebrx
- openwebrx.dist
- pothos
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- soapyuhd
- srsran
- srsran.dev
- suscan
- trunk-recorder
- uhd
- uhd.dev
- uhdMinimal
- uhdMinimal.dev

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- gnuradio
- gnuradio.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev

  :white_check_mark: 4 packages built:

- gnuradioMinimal
- gnuradioMinimal.man
- gqrx (gqrx-portaudio)
- gqrx-gr-audio

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio

  :white_check_mark: 6 packages built:

- gnuradio
- gnuradio.man
- gnuradioMinimal
- gnuradioMinimal.man
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev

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
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/knjasbab448vagfvcdglvjgipm86ns03-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/knjasbab448vagfvcdglvjgipm86ns03-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_X86 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/mhfn813bcl6zmdhfixqc532nh29pwm5f-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/1qh3nd2iz9b42zjwsjxs482kdk2x7ccd-libbladeRF-2025.10/include/ -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include -I/nix/store/rggzr6nc5jida5x16009cj6v8nqmjhrg-hackrf-2024.02.1/include/libhackrf -I/nix/store/ssxz4zrby6lxrcd15043jqdm0waiz8pk-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/26ijwag856mby2pnclzwf62v2sx0715k-limesuite-23.11.0/include -I/nix/store/knjasbab448vagfvcdglvjgipm86ns03-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unterminated-string-initialization-Werror=unterminated-string-initialization8;;]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>

---

Error logs: `aarch64-linux`

dump1090-fa
<pre>Running phase: buildPhase
build flags: SHELL=/nix/store/q1lr86rzsxxbbqdz8m6bcv94saaz8wlv-bash-5.3p3/bin/bash DUMP1090_VERSION=10.2 showconfig dump1090 view1090 faup1090
Building with:
  Version string:   10.2
  Architecture:     aarch64
  DSP mix:          aarch64
  RTLSDR support:   yes
  BladeRF support:  yes
  HackRF support:   yes
  LimeSDR support:  yes
  SoapySDR support: yes
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/sqp5grkpadbwzb2ay2778di0hxild6pz-soapysdr-0.8.1-unstable-2025-10-05-03/include -c dump1090.c -o dump1090.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/sqp5grkpadbwzb2ay2778di0hxild6pz-soapysdr-0.8.1-unstable-2025-10-05-03/include -c anet.c -o anet.o
gcc  -I. -D_POSIX_C_SOURCE=200112L -DMODES_DUMP1090_VERSION=\&quot;10.2\&quot; -DMODES_DUMP1090_VARIANT=\&quot;dump1090-fa\&quot; -D_DEFAULT_SOURCE -DENABLE_CPUFEATURES -Icpu_features/include -DENABLE_RTLSDR -DENABLE_BLADERF -DENABLE_HACKRF -DENABLE_LIMESDR -DENABLE_SOAPYSDR -DSTARCH_MIX_AARCH64 -O3 -g -std=c11 -fno-common -Wall -Wmissing-declarations -Werror -Wformat-signedness -W -I/nix/store/nfj4x5wjmb31pr98hfrm1hp94r1q91yl-rtl-sdr-blog-1.3.5-dev/include/ -I/nix/store/r9h70crjz6g380fm68n18fihajvd535n-libbladeRF-2025.10/include/ -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include -I/nix/store/c2xmf5mbqwa0mkr2w512592m673fn80z-hackrf-2024.02.1/include/libhackrf -I/nix/store/md86n8l5isknzhy4kbi100zvyq99xl9i-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/store/2kg98kv74l8d310pv31l27nmhj34lakg-limesuite-23.11.0/include -I/nix/store/sqp5grkpadbwzb2ay2778di0hxild6pz-soapysdr-0.8.1-unstable-2025-10-05-03/include -c interactive.c -o interactive.o
interactive.c: In function &#x27;interactiveShowData&#x27;:
interactive.c:143:23: error: initializer-string for array of &#x27;char&#x27; truncates NUL terminator but destination lacks &#x27;nonstring&#x27; attribute (5 chars into 4 available) [-Werror=unterminated-string-initialization]
  143 |     char spinner[4] = &quot;|/-\\&quot;;
      |                       ^~~~~~~
cc1: all warnings being treated as errors
make: *** [Makefile:223: interactive.o] Error 1</pre>
