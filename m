From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.video: Fix build & install
Date: Thu, 13 Nov 2025 13:43:12 +0000
Message-ID: <458729.c3527884121@nixpkgs.nixlore.dev>
In-Reply-To: <458729@nixpkgs.nixlore.dev>
References: <458729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458729#issuecomment-3527884121
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this package darwin relevant?
If it is: That doesn't seem to build.
If it is not: We should define the meta data more specifically.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458729`
Commit: `e8119a9f16d7469f9a8a252c194b98401c47433b`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- octavePackages.video

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `aarch64-darwin`

octavePackages.video
<pre>
Sourcing write-required-octave-packages-hook.sh
Using writeRequiredOctavePackagesPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/gn4x1mmqhyqv2nd9gjd70qcac03xyzav-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
/nix/var/nix/builds/nix-53831-3070036456/source/src /nix/var/nix/builds/nix-53831-3070036456/source
patching script interpreter paths in bootstrap configure
find: 'configure': No such file or directory
bootstrap: interpreter directive changed from "#!/bin/bash" to "/nix/store/ny5ngjbcqpn01bj3j8fxq1nbqiyaw78q-bash-5.3p3/bin/bash"
checking whether the C++ compiler works... yes
checking for C++ compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking for mkoctfile... yes
checking pkg-config is at least version 0.9.0... yes
checking for libswscale, libavformat, libavcodec, libavutil... yes
configure: creating ./config.status
config.status: creating Makefile
configure:

Octave-Forge video package is now configured with

   FFMPEG LIBS:       -L/nix/store/pn2xfb12gwz4ncfvha2z7z9xb3d97lb6-ffmpeg-8.0-lib/lib -lswscale -lavformat -lavcodec -lavutil
   FFMPEG CFLAGS:     -I/nix/store/hhw76hzi6k1swjg7r3clkyndfh5xgsqf-ffmpeg-8.0-dev/include
   DEFS:              -DPACKAGE_NAME=\"Octave-Forge\ video\ package\" -DPACKAGE_TARNAME=\"octave-forge-video-package\" -DPACKAGE_VERSION=\"2.1.1\" -DPACKAGE_STRING=\"Octave-Forge\ video\ package\ 2.1.1\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\"

/nix/var/nix/builds/nix-53831-3070036456/source
In file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
[1m/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:236:24: [0m[0;1;35mwarning: [0m[1m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations][0m
  236 |   std::unique_ptr<std::wbuffer_convert<convfacet_u8, [0;34mchar[0m>> m_converter;[0m
      | [0;1;32m                       ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: [0m[0;1;36mnote: [0m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here[0m
 3356 | [0;34mclass[0m _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : [0;34mpublic[0m basic_streambuf<_Elem, _Tr> {[0m
      | [0;1;32m                           ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'[0m
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED[0m
      | [0;1;32m                                        ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED'[0m
  696 | #      define _LIBCPP_DEPRECATED [0;34m__attribute__[0m((__deprecated__))[0m
      | [0;1;32m                                                ^
[0mIn file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
[1m/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:148:34: [0m[0;1;35mwarning: [0m[1m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations][0m
  148 |           = std::unique_ptr<std::wbuffer_convert<convfacet_u8, [0;34mchar[0m>>[0m
      | [0;1;32m                                 ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: [0m[0;1;36mnote: [0m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here[0m
 3356 | [0;34mclass[0m _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : [0;34mpublic[0m basic_streambuf<_Elem, _Tr> {[0m
      | [0;1;32m                           ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'[0m
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED[0m
      | [0;1;32m                                        ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED'[0m
  696 | #      define _LIBCPP_DEPRECATED [0;34m__attribute__[0m((__deprecated__))[0m
      | [0;1;32m                                                ^
[0mIn file included from __cap_ffmpeg_wrapper__.cc:18:
In file included from ./cap_ffmpeg_impl_ov.hpp:108:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-dld.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/defun-int.h:33:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-builtin.h:35:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov-fcn.h:37:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ovl.h:38:
In file included from /nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/ov.h:71:
[1m/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/../octave/oct-stream.h:149:23: [0m[0;1;35mwarning: [0m[1m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' is deprecated [-Wdeprecated-declarations][0m
  149 |             ([0;34mnew[0m std::wbuffer_convert<convfacet_u8, [0;34mchar[0m>[0m
      | [0;1;32m                      ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/locale:3356:28: [0m[0;1;36mnote: [0m'wbuffer_convert<octave::string::deletable_facet<octave::string::codecvt_u8>, char>' has been explicitly marked deprecated here[0m
 3356 | [0;34mclass[0m _LIBCPP_TEMPLATE_VIS _LIBCPP_DEPRECATED_IN_CXX17 wbuffer_convert : [0;34mpublic[0m basic_streambuf<_Elem, _Tr> {[0m
      | [0;1;32m                           ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:731:41: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED_IN_CXX17'[0m
  731 | #    define _LIBCPP_DEPRECATED_IN_CXX17 _LIBCPP_DEPRECATED[0m
      | [0;1;32m                                        ^
[0m[1m/nix/store/qrqws7rbynwdg34kig3mp33rjsar32dd-libcxx-19.1.2+apple-sdk-15.5/include/c++/v1/__config:696:49: [0m[0;1;36mnote: [0mexpanded from macro '_LIBCPP_DEPRECATED'[0m
  696 | #      define _LIBCPP_DEPRECATED [0;34m__attribute__[0m((__deprecated__))[0m
      | [0;1;32m                                                ^
[0mIn file included from __cap_ffmpeg_wrapper__.cc:18:
[1m./cap_ffmpeg_impl_ov.hpp:655:9: [0m[0;1;31merror: [0m[1muse of undeclared identifier 'avcodec_close'; did you mean 'avio_close'?[0m
  655 |         avcodec_close( context );[0m
      | [0;1;32m        ^~~~~~~~~~~~~
[0m      | [0;32m        avio_close
[0m[1m/nix/store/hhw76hzi6k1swjg7r3clkyndfh5xgsqf-ffmpeg-8.0-dev/include/libavformat/avio.h:693:5: [0m[0;1;36mnote: [0m'avio_close' declared here[0m
  693 | [0;34mint[0m avio_close(AVIOContext *s);[0m
      | [0;1;32m    ^
[0mIn file included from __cap_ffmpeg_wrapper__.cc:18:
[1m./cap_ffmpeg_impl_ov.hpp:655:24: [0m[0;1;31merror: [0m[1mcannot initialize a parameter of type 'AVIOContext *' with an lvalue of type 'AVCodecContext *'[0m
  655 |         avcodec_close( context );[0m
      | [0;1;32m                       ^~~~~~~
[0m[1m/nix/store/hhw76hzi6k1swjg7r3clkyndfh5xgsqf-ffmpeg-8.0-dev/include/libavformat/avio.h:693:29: [0m[0;1;36mnote: [0mpassing argument to parameter 's' here[0m
  693 | [0;34mint[0m avio_close(AVIOContext *s);[0m
      | [0;1;32m                            ^
[0mIn file included from __cap_ffmpeg_wrapper__.cc:18:
[1m./cap_ffmpeg_impl_ov.hpp:1505:12: [0m[0;1;31merror: [0m[1muse of undeclared identifier 'av_stream_get_side_data'[0m
 1505 |     data = av_stream_get_side_data(video_st, AV_PKT_DATA_DISPLAYMATRIX, NULL);[0m
      | [0;1;32m           ^~~~~~~~~~~~~~~~~~~~~~~
[0m3 warnings and 3 errors generated.
make: *** [Makefile:12: __cap_ffmpeg_wrapper__.oct] Fehler 1
make: Verzeichnis „/nix/store/kxlvzm6kxxqj26q94pc0z47zm5zgmck0-octave-10.3.0-video-2.1.3/video-2.1.3/src“ wird betreten
/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/bin/mkoctfile-10.3.0 -Wall -v -I/nix/store/hhw76hzi6k1swjg7r3clkyndfh5xgsqf-ffmpeg-8.0-dev/include -DPACKAGE_NAME=\"Octave-Forge\ video\ package\" -DPACKAGE_TARNAME=\"octave-forge-video-package\" -DPACKAGE_VERSION=\"2.1.1\" -DPACKAGE_STRING=\"Octave-Forge\ video\ package\ 2.1.1\" -DPACKAGE_BUGREPORT=\"\" -DPACKAGE_URL=\"\" __cap_ffmpeg_wrapper__.cc  -L/nix/store/pn2xfb12gwz4ncfvha2z7z9xb3d97lb6-ffmpeg-8.0-lib/lib -lswscale -lavformat -lavcodec -lavutil  -g -O2
clang++ -c  -fPIC -I/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave/.. -I/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include/octave-10.3.0/octave -I/nix/store/n0msj17p9g6kkw45nlmwmkvqvl711g58-octave-10.3.0/include  -pthread -g -O2 -g  -Wall -O2  -I/nix/store/hhw76hzi6k1swjg7r3clkyndfh5xgsqf-ffmpeg-8.0-dev/include  -DPACKAGE_NAME="Octave-Forge video package" -DPACKAGE_TARNAME="octave-forge-video-package" -DPACKAGE_VERSION="2.1.1" -DPACKAGE_STRING="Octave-Forge video package 2.1.1" -DPACKAGE_BUGREPORT="" -DPACKAGE_URL="" __cap_ffmpeg_wrapper__.cc -o /nix/var/nix/builds/nix-53831-3070036456/oct-SFSKGK.o
make: Verzeichnis „/nix/store/kxlvzm6kxxqj26q94pc0z47zm5zgmck0-octave-10.3.0-video-2.1.3/video-2.1.3/src“ wird verlassen

error: pkg: error running 'make' for the video package
error: called from
    configure_make at line 117 column 9
    build at line 79 column 7
    pkg at line 744 column 7

</pre>
