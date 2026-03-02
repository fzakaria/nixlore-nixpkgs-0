From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 10.3.0 -> 11.1.0
Date: Mon, 02 Mar 2026 11:39:21 +0000
Message-ID: <495669.c3983848896@nixpkgs.nixlore.dev>
In-Reply-To: <495669@nixpkgs.nixlore.dev>
References: <495669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495669#issuecomment-3983848896
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495669`
Commit: `23a41c43e3aa5b3556e09d07d884746232f133b3`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- minc_widgets
- octavePackages.audio
- octavePackages.zeromq
- openems
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python314Packages.python-csxcad
- python314Packages.python-csxcad.dist

  :white_check_mark: 58 packages built:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.arduino
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- vpv

---
### `aarch64-darwin`

  :x: 54 packages failed to build:

- gama
- jupyter-all
- octave
- octave-kernel.launcher
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq

---

Error logs: `x86_64-linux`

octavePackages.audio
<pre>  102 | count(_ExecutionPolicy&amp;&amp; __exec, _ForwardIterator __first, _ForwardIterator __last, const _Tp&amp; __value);
      | ^~~~~
make: *** [Makefile:14: midi_object.o] Error 1
make: *** Waiting for unfinished jobs....
make: Entering directory &#x27;/nix/store/2bhnhzwjvr120b3j8d9n5s3mm68pza21-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevinfo.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c mididevice.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midi_object.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midisend.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midirecv.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midistat.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c midiflush.cc -g -O2 -pthread -D__UNIX_JACK__ -DJACK_HAS_PORT_RENAME -D__LINUX_ALSA__ -I/nix/store/xrvk8r7qf0ay82jcdq0a7bx5dsr9s3s3-rtmidi-6.0.0/include/rtmidi -pthread -DHAVE_CONFIG_H
make: Leaving directory &#x27;/nix/store/2bhnhzwjvr120b3j8d9n5s3mm68pza21-octave-11.1.0-audio-2.0.5/audio-2.0.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the audio package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

octavePackages.zeromq
<pre>/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c setsockopt.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c socket.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c strerror.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c unbind.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c version.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c properties.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c zeromq.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c has.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c z85_encode.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c z85_decode.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c curve_keypair.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c curve_public.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
/nix/store/x4bkzbjc8m4pxq1rlizcmsm1065bsv8i-octave-11.1.0/bin/mkoctfile-11.1.0 -c pkglock.cc -g -O2 -I/nix/store/am0bip2pj4z62l4ir6sigfjbzrald5v2-zeromq-4.3.5/include -DHAVE_CONFIG_H
make: Leaving directory &#x27;/nix/store/kdq33cr4bqh7ysaq11cknbfsxdr796xl-octave-11.1.0-zeromq-1.5.5/zeromq-1.5.5/src&#x27;

error: pkg: error running &#x27;make&#x27; for the zeromq package
error: called from
    configure_make at line 121 column 9
    build at line 79 column 7
    pkg at line 817 column 7</pre>

---

Error logs: `aarch64-darwin`

octave
<pre>checking for uid_t in sys/types.h... (cached) yes
checking for uint64_t... yes
checking for dev_t... yes
checking for ino_t... yes
checking for ptrdiff_t... (cached) yes
checking for long long int... yes
checking for unsigned long long int... yes
checking size of long double... 8
checking for struct stat.st_blksize... yes
checking for struct stat.st_blocks... yes
checking for struct stat.st_rdev... yes
checking for struct group.gr_passwd... no
checking whether struct tm is in sys/time.h or time.h... time.h
checking for struct tm.tm_zone... (cached) yes
checking whether clang++ allows overload of char, int8_t, and uint8_t... yes
checking whether quiet NaN values are conformant to IEEE 754-2008... yes
checking whether quiet NaN values retain payload on arithmetic operations... yes
checking whether C++ STL supports std::from_chars for double precision floating-point... no
checking for fast_float/fast_float.h... no
configure: error: If the C++ STL does not support std::from_chars for double precision floating-point, the fast-float header-only library needs to be installed.</pre>
