From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.66 -> 2.4.67
Date: Wed, 06 May 2026 05:04:30 +0000
Message-ID: <517132.c4385270257@nixpkgs.nixlore.dev>
In-Reply-To: <517132@nixpkgs.nixlore.dev>
References: <517132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517132#issuecomment-4385270257
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the perl package here hasn't been updated since 2021, and was also broken in the previous couple of updates, but i don't want to maintain apache enough to work out what's wrong with it.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517132`
Commit: `5e29ff9df3774f11e022539ebe2867d40acc6475`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- perl5Packages.libapreq2

  :white_check_mark: 71 packages built:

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
- apacheHttpdPackages.mod_tile
- apacheHttpdPackages.mod_timestamp
- apacheHttpdPackages.mod_wsgi3
- apacheHttpdPackages.subversion
- apacheHttpdPackages.subversion.dev
- apacheHttpdPackages.subversion.man
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- dropbox-cli
- dropbox-cli.nautilusExtension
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
- insync-nautilus
- mapcache
- mate-user-share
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

Error logs: `x86_64-linux`

perl5Packages.libapreq2
<pre>libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/frfih22jdc411i0dykqj2ply822cd605-apache-httpd-2.4.67-dev/include -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/frfih22jdc411i0dykqj2ply822cd605-apache-httpd-2.4.67-dev/include  -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include  -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/frfih22jdc411i0dykqj2ply822cd605-apache-httpd-2.4.67-dev/include -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib/libapr-1.la /nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include  -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/wbyqkb1vpm41s4jb8pv0i9h4jv08xdrv-openssl-3.6.1/lib -L/nix/store/w4laxzma2nr0spvc7qjz0dibaziybwas-db-5.3.28/lib -L/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib -L/nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
sh: write error: Broken pipe
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib/libexpat.so -L/nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib /nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/wbyqkb1vpm41s4jb8pv0i9h4jv08xdrv-openssl-3.6.1/lib -L/nix/store/w4laxzma2nr0spvc7qjz0dibaziybwas-db-5.3.28/lib -L/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib -L/nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib /nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib/libapr-1.so
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>
