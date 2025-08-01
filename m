From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: unpin autotools
Date: Fri, 01 Aug 2025 05:49:30 +0000
Message-ID: <427310.c3142408067@nixpkgs.nixlore.dev>
In-Reply-To: <427310@nixpkgs.nixlore.dev>
References: <427310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427310#issuecomment-3142408067
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427310`
Commit: `3c677d4754405c2607295bc244e815f507aab1ee`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- apacheHttpdPackages.mod_python
- apacheHttpdPackages.mod_tile
- perl538Packages.libapreq2
- perl540Packages.libapreq2

  :white_check_mark: 156 packages built:

- apacheHttpd
- apacheHttpd.dev
- apacheHttpd.doc
- apacheHttpd.man
- apacheHttpdPackages.mod_auth_mellon
- apacheHttpdPackages.mod_ca
- apacheHttpdPackages.mod_crl
- apacheHttpdPackages.mod_cspnonce
- apacheHttpdPackages.mod_csr
- apacheHttpdPackages.mod_dnssd
- apacheHttpdPackages.mod_fastcgi
- apacheHttpdPackages.mod_itk
- apacheHttpdPackages.mod_jk
- apacheHttpdPackages.mod_mbtiles
- apacheHttpdPackages.mod_ocsp
- apacheHttpdPackages.mod_perl
- apacheHttpdPackages.mod_pkcs12
- apacheHttpdPackages.mod_scep
- apacheHttpdPackages.mod_spkac
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- apr
- apr.dev
- aprutil
- aprutil.dev
- budgie-control-center
- budgie-control-center.debug
- cabal2nix
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- davinci-resolve
- davinci-resolve-studio
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- file-roller
- flightgear
- git-doc (git-doc.debug, git-doc.doc, gitFull.doc)
- gitFull
- gitFull.debug
- gitSVN
- gitSVN.debug
- gitSVN.doc
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnome-user-share
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hydra
- hydra.doc
- ikiwiki-full
- insync-nautilus
- kdePackages.kdev-php
- kdePackages.kdev-php.debug
- kdePackages.kdev-php.dev
- kdePackages.kdev-php.devtools
- kdePackages.kdev-python
- kdePackages.kdev-python.debug
- kdePackages.kdev-python.dev
- kdePackages.kdev-python.devtools
- kdePackages.kdevelop
- kdePackages.kdevelop.debug
- kdePackages.kdevelop.dev
- kdePackages.kdevelop.devtools
- kdesvn
- log4cxx
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mapcache
- mate.mate-user-share
- miktex
- modsecurity_standalone
- modsecurity_standalone.nginx
- nautilus
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nautilus-open-in-blackbox
- nautilus-python
- nautilus-python.dev
- nautilus-python.devdoc
- nautilus-python.doc
- nautilus.dev
- nautilus.devdoc
- neko
- nemo-fileroller
- nemo-with-extensions
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- patroni
- patroni.dist
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.SVNSimple
- perl538Packages.SVNSimple.devdoc
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perl540Packages.GoferTransporthttp
- perl540Packages.GoferTransporthttp.devdoc
- perl540Packages.SVNSimple
- perl540Packages.SVNSimple.devdoc
- perl540Packages.mod_perl2
- perl540Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- python312Packages.pysvn
- python312Packages.rbtools
- python312Packages.rbtools.dist
- python312Packages.ydiff
- python312Packages.ydiff.dist
- python313Packages.rbtools
- python313Packages.rbtools.dist
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- rapidsvn
- redwax-tool
- serf
- simgear
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- themechanger
- tomcat-native
- vcstool
- vcstool.dist
- wp4nix
- xsecurelock
- zkfuse

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_python
<pre>config.status: creating scripts/mod_python
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash
make[1]: Entering directory '/build/source/src'

Building mod_python.so.

/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/bin/apxs -I/build/source/src/include -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13   -c mod_python.c _apachemodule.c requestobject.c tableobject.c util.c serverobject.c connobject.c filterobject.c hlist.c hlistobject.c finfoobject.c version.c include/_apachemodule.h  include/filterobject.h  include/hlist.h include/mod_python.h  include/psp_flex.h include/psp_parser.h include/requestobject.h include/tableobject.h include/connobject.h include/finfoobject.h include/hlistobject.h include/mp_version.h include/_pspmodule.h  include/psp_string.h  include/serverobject.h include/util.h -L/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib -lpython3.13 -ldl -L/nix/store/sdyl0b9k0ijgdfwba9cgp76m81nhm387-libxcrypt-4.4.38/lib -lm
/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include   -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -I/build/source/src/include -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13  -c -o mod_python.lo mod_python.c && touch mod_python.slo
/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include   -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -I/build/source/src/include -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13 -I/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/include/python3.13  -c -o _apachemodule.lo _apachemodule.c && touch _apachemodule.slo
_apachemodule.c: In function '_apache_module_init':
_apachemodule.c:857:5: error: implicit declaration of function '_PyImport_FixupExtensionObject' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  857 |     _PyImport_FixupExtensionObject(m, name, name
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
apxs:Error: Command failed with rc=65536
.
make[1]: *** [Makefile:57: mod_python.so] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:34: do_dso] Error 2</pre>

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    3.37 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.01 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.03 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.02 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.05 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 240.72 sec

The following tests FAILED:
	  6 - render_expired (Timeout)
	  7 - render_list (Timeout)
	  8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

perl538Packages.libapreq2
<pre>libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include  -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib/libapr-1.la /nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include  -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/lyl9yxxz8a3mlaxvm0jln6mglpbf2fha-openssl-3.5.1/lib -L/nix/store/k2zdk4afahaksh1wg9bz642lw8cfig7c-db-5.3.28/lib -L/nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib -L/nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
sh: write error: Broken pipe
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib/libexpat.so -L/nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib /nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/lyl9yxxz8a3mlaxvm0jln6mglpbf2fha-openssl-3.5.1/lib -L/nix/store/k2zdk4afahaksh1wg9bz642lw8cfig7c-db-5.3.28/lib -L/nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib -L/nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib /nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib/libapr-1.so
/nix/store/wi0nl3i48dl27dalzrrlq4n9a6mrl63y-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>

perl540Packages.libapreq2
<pre>libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include  -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/djlmbb2nv5y53yb52dm4rz9l15fy60kr-apache-httpd-2.4.62-dev/include -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib/libapr-1.la /nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
sh: write error: Broken pipe
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/ydljy11jwhcd721ps7ln3m2n9l9gkpy5-apr-1.7.6-dev/include  -I/nix/store/8d5lsvanc9dvbshg7pwr1pqz37i70nxs-apr-util-1.6.3-dev/include -I/nix/store/b97gjl5zygaf6vzxsa1lf7jih8q4xi00-openssl-3.5.1-dev/include -I/nix/store/qq9g6xs6lmw6fvhj06sbzrh1wyf5mlsi-db-5.3.28-dev/include -I/nix/store/5ch25sh77f1jyrfk75m5xgm3bpcz16gr-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/lyl9yxxz8a3mlaxvm0jln6mglpbf2fha-openssl-3.5.1/lib -L/nix/store/k2zdk4afahaksh1wg9bz642lw8cfig7c-db-5.3.28/lib -L/nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib -L/nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib/libexpat.so -L/nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib /nix/store/7x7qnwxhhsl1jvg6r1a8wh2x4fbjd7ps-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/lyl9yxxz8a3mlaxvm0jln6mglpbf2fha-openssl-3.5.1/lib -L/nix/store/k2zdk4afahaksh1wg9bz642lw8cfig7c-db-5.3.28/lib -L/nix/store/p23www756j3bjy9l1bf5bkwmr2vvd6h1-expat-2.7.1/lib -L/nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib /nix/store/zjzc9khqji3czb8f3fh1c2mpc9ll31n3-apr-1.7.6/lib/libapr-1.so
/nix/store/wi0nl3i48dl27dalzrrlq4n9a6mrl63y-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>
