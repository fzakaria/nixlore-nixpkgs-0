From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxisf: 0.2.13 -> 0.2.14
Date: Thu, 22 Oct 2026 07:27:49 +0000
Message-ID: <577164.r5610632728@nixpkgs.nixlore.dev>
In-Reply-To: <577164@nixpkgs.nixlore.dev>
References: <577164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577164#pullrequestreview-5610632728
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

siril fails due to a now ambiguous "open" call into libXISF. siril needs a trival patch or new upstream release.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577164`
Commit: `ccfdccdd202c2e73d581585f4ea5c3bea0aef76a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- siril

  :white_check_mark: 57 packages built:

- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full
- indi-full-nonfree
- indi-with-drivers
- indilib
- kstars
- libxisf
- stellarium

---

siril
<pre>    • candidate 2: &#x27;void LibXISF::XISFReader::open(const std::filesystem::__cxx11::path&amp;)&#x27;
      /nix/store/b242czx3gdli0lkxqlqdqh6rng3kcm8g-libxisf-0.2.14/include/libxisf.h:380:10:
        380 |     void open(const std::filesystem::path &amp;path);
            |          ^~~~
[198/307] Compiling C object src/libsiril.a.p/gui_conversion.c.o
[199/307] Compiling C object src/libsiril.a.p/gui_documentation.c.o
[200/307] Compiling C object src/libsiril.a.p/gui_dialog_preview.c.o
[201/307] Compiling C object src/libsiril.a.p/gui_curves.c.o
[202/307] Compiling C object src/libsiril.a.p/gui_dialogs.c.o
[203/307] Compiling C object src/libsiril.a.p/gui_fix_xtrans_af.c.o
[204/307] Compiling C++ object src/libsiril.a.p/opencv_kombat_kombat.cpp.o
[205/307] Compiling C++ object src/libsiril.a.p/filters_deconvolution_gf_estimate.cpp.o
[206/307] Compiling C object src/libsiril.a.p/gui_epf.c.o
[207/307] Compiling C object src/libsiril.a.p/gui_callbacks.c.o
[208/307] Compiling C object src/libsiril.a.p/gui_cut.c.o
[209/307] Compiling C++ object src/libsiril.a.p/filters_deconvolution_deconvolve.cpp.o
[210/307] Compiling C++ object src/libsiril.a.p/opencv_guidedfilter.cpp.o
[211/307] Compiling C++ object src/libsiril.a.p/opencv_opencv.cpp.o
[212/307] Compiling C++ object src/libsiril.a.p/io_healpix_healpix.cpp.o
ninja: build stopped: subcommand failed.</pre>
