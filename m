From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: make dependency on lynx optional
Date: Sat, 07 Feb 2026 22:04:09 +0000
Message-ID: <486522.c3865600748@nixpkgs.nixlore.dev>
In-Reply-To: <486522@nixpkgs.nixlore.dev>
References: <486522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486522#issuecomment-3865600748
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486522`
Commit: `99c9e16523e4cbde1e49b6bea9c706da0bb05f43`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- apacheHttpdPackages.mod_tile
- perl5Packages.libapreq2

  :white_check_mark: 68 packages built:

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
- apacheHttpdPackages.mod_python
- apacheHttpdPackages.mod_scep
- apacheHttpdPackages.mod_spkac
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- eiciel
- eiciel.nautilusExtension
- file-roller
- gnome-control-center
- gnome-control-center.debug
- gnome-terminal
- gnome-user-share
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe_4_0
- mapcache
- mate.mate-user-share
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
- nixpkgs-manual
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl5Packages.GoferTransporthttp
- perl5Packages.GoferTransporthttp.devdoc
- perl5Packages.mod_perl2
- perl5Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `aarch64-linux`

apacheHttpdPackages.mod_tile
<pre>        Start 329: bad_httpd_config_22
329/333 Test #329: bad_httpd_config_22 ...................................................   Passed    0.03 sec
        Start 330: bad_httpd_config_23
330/333 Test #330: bad_httpd_config_23 ...................................................   Passed    0.03 sec
        Start 331: bad_httpd_config_24
331/333 Test #331: bad_httpd_config_24 ...................................................   Passed    0.03 sec
        Start 332: bad_httpd_config_25
332/333 Test #332: bad_httpd_config_25 ...................................................   Passed    0.03 sec
        Start 333: bad_httpd_config_26
333/333 Test #333: bad_httpd_config_26 ...................................................   Passed    0.03 sec

99% tests passed, 2 tests failed out of 333

Total Test time (real) = 598.76 sec

The following tests FAILED:
	 13 - render_expired_sock_file (Timeout)
	125 - render_expired_sock_memcached_custom (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

perl5Packages.libapreq2
<pre>/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/rxprivgrxp1pi7082n3v9nxjxnnj7bb5-apache-httpd-2.4.66-dev/include  -I/nix/store/7wg9rk5vmvjz0pma1m9rcnn8axmypzbl-apr-1.7.6-dev/include  -I/nix/store/31ywpmhsxqyrhd3dj65zs8mpyn6fh0ys-apr-util-1.6.3-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/1k76364qz5748v9ia5pwhmmmg1997pva-db-5.3.28-dev/include -I/nix/store/0r2gz8iy73nj19hwmxwyp1hxxy3sdysv-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/rxprivgrxp1pi7082n3v9nxjxnnj7bb5-apache-httpd-2.4.66-dev/include -I/nix/store/7wg9rk5vmvjz0pma1m9rcnn8axmypzbl-apr-1.7.6-dev/include -I/nix/store/31ywpmhsxqyrhd3dj65zs8mpyn6fh0ys-apr-util-1.6.3-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/1k76364qz5748v9ia5pwhmmmg1997pva-db-5.3.28-dev/include -I/nix/store/0r2gz8iy73nj19hwmxwyp1hxxy3sdysv-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/rxprivgrxp1pi7082n3v9nxjxnnj7bb5-apache-httpd-2.4.66-dev/include  -I/nix/store/7wg9rk5vmvjz0pma1m9rcnn8axmypzbl-apr-1.7.6-dev/include  -I/nix/store/31ywpmhsxqyrhd3dj65zs8mpyn6fh0ys-apr-util-1.6.3-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/1k76364qz5748v9ia5pwhmmmg1997pva-db-5.3.28-dev/include -I/nix/store/0r2gz8iy73nj19hwmxwyp1hxxy3sdysv-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/rxprivgrxp1pi7082n3v9nxjxnnj7bb5-apache-httpd-2.4.66-dev/include -I/nix/store/7wg9rk5vmvjz0pma1m9rcnn8axmypzbl-apr-1.7.6-dev/include -I/nix/store/31ywpmhsxqyrhd3dj65zs8mpyn6fh0ys-apr-util-1.6.3-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/1k76364qz5748v9ia5pwhmmmg1997pva-db-5.3.28-dev/include -I/nix/store/0r2gz8iy73nj19hwmxwyp1hxxy3sdysv-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/9c7vpwi1p3db6h5kg1bph28mgyxnp58r-apr-1.7.6/lib/libapr-1.la /nix/store/q2kz525ikpn3wrxp39sqxf7vv5g0wziw-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/7wg9rk5vmvjz0pma1m9rcnn8axmypzbl-apr-1.7.6-dev/include  -I/nix/store/31ywpmhsxqyrhd3dj65zs8mpyn6fh0ys-apr-util-1.6.3-dev/include -I/nix/store/sj1cs44xx1bfm0njxrrqmxcbxyidb3b9-openssl-3.6.0-dev/include -I/nix/store/1k76364qz5748v9ia5pwhmmmg1997pva-db-5.3.28-dev/include -I/nix/store/0r2gz8iy73nj19hwmxwyp1hxxy3sdysv-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/q2kz525ikpn3wrxp39sqxf7vv5g0wziw-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib -L/nix/store/1jvvhif85jx0qiw6hw46aacim7msq39d-db-5.3.28/lib -L/nix/store/70w1yqwznvpr0b99390q81piwp3b7fmb-expat-2.7.3/lib -L/nix/store/9c7vpwi1p3db6h5kg1bph28mgyxnp58r-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/70w1yqwznvpr0b99390q81piwp3b7fmb-expat-2.7.3/lib/libexpat.so -L/nix/store/q2kz525ikpn3wrxp39sqxf7vv5g0wziw-apr-util-1.6.3/lib /nix/store/q2kz525ikpn3wrxp39sqxf7vv5g0wziw-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/hw4x8wh7fpipsqc96icii9s3pvndxc1v-openssl-3.6.0/lib -L/nix/store/1jvvhif85jx0qiw6hw46aacim7msq39d-db-5.3.28/lib -L/nix/store/70w1yqwznvpr0b99390q81piwp3b7fmb-expat-2.7.3/lib -L/nix/store/9c7vpwi1p3db6h5kg1bph28mgyxnp58r-apr-1.7.6/lib /nix/store/9c7vpwi1p3db6h5kg1bph28mgyxnp58r-apr-1.7.6/lib/libapr-1.so
/nix/store/nki6kv8c7ljlcgvihm7xnwrqi8i49cvn-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>
