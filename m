From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fltk 1.3.8 -> 1.3.11, clean up
Date: Fri, 26 Sep 2025 17:41:28 +0000
Message-ID: <446331.c3339819941@nixpkgs.nixlore.dev>
In-Reply-To: <446331@nixpkgs.nixlore.dev>
References: <446331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446331#issuecomment-3339819941
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446331`
Commit: `47a5a7e05da4b5def40fc6f9b27f61a4bfb18f83`

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- dillo-plus
- octavePackages.geometry
- octavePackages.mapping

  :white_check_mark: 67 packages built:

- dillo
- dillo.doc
- dillo.man
- flamp
- fldigi
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- gama
- gmsh
- jupyter-all
- octave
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
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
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
- python312Packages.gmsh
- python313Packages.gmsh

---

Error logs: `aarch64-darwin`

dillo-plus
<pre>Making all in lout
make[1]: Entering directory &#x27;/private/tmp/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-0/source/lout&#x27;
clang++ -I. -I.. -I/usr/local/include -g -O2 -DD_DNS_THREADED -D_REENTRANT -DHAVE_CONFIG -D_THREAD_SAFE -Wall -W -Wno-unused-parameter -Waggregate-return -Wl,--no-as-needed -fno-rtti -fno-exceptions -c container.cc
clang++: warning: -Wl,--no-as-needed: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
In file included from container.cc:23:
In file included from ./container.hh:4:
In file included from ./object.hh:7:
./misc.hh:384:13: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  384 |       this-&gt;arrayExtra = NULL;
      |       ~~~~  ^
./misc.hh:388:21: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |               ~~~~  ^
./misc.hh:388:35: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |                                 ~ ^
3 errors generated.
make[1]: *** [Makefile:10: container.o] Error 1
make[1]: Leaving directory &#x27;/private/tmp/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-0/source/lout&#x27;
make: *** [Makefile:5: all] Error 2</pre>

octavePackages.geometry
<pre>2 errors generated.
make: *** [Makefile:15: polygon.o] Error 1
make: *** Waiting for unfinished jobs....
1 warning and 2 errors generated.
make: *** [Makefile:15: martinez.o] Error 1
2 errors generated.
make: *** [Makefile:15: connector.o] Error 1
make: Entering directory &#x27;/nix/store/9175dq2jkbwva5fm7klrz83ckyz4aaq4-octave-10.2.0-geometry-unstable-2021-07-07/geometry-unstable-2021-07-07/src&#x27;
/nix/store/naf0lnip11p05kxd3ilvajlmyb8m6xpz-octave-10.2.0/bin/mkoctfile-10.2.0 -Wall -mex -g clipper.cpp mexclipper.cpp
/nix/store/naf0lnip11p05kxd3ilvajlmyb8m6xpz-octave-10.2.0/bin/mkoctfile-10.2.0 -c connector.cpp -o connector.o
/nix/store/naf0lnip11p05kxd3ilvajlmyb8m6xpz-octave-10.2.0/bin/mkoctfile-10.2.0 -c martinez.cpp -o martinez.o
/nix/store/naf0lnip11p05kxd3ilvajlmyb8m6xpz-octave-10.2.0/bin/mkoctfile-10.2.0 -c polygon.cpp -o polygon.o
/nix/store/naf0lnip11p05kxd3ilvajlmyb8m6xpz-octave-10.2.0/bin/mkoctfile-10.2.0 -c utilities.cpp -o utilities.o
make: Leaving directory &#x27;/nix/store/9175dq2jkbwva5fm7klrz83ckyz4aaq4-octave-10.2.0-geometry-unstable-2021-07-07/geometry-unstable-2021-07-07/src&#x27;

error: pkg: error running &#x27;make&#x27; for the geometry package
error: called from
    configure_make at line 117 column 9
    build at line 79 column 7
    pkg at line 744 column 7</pre>
