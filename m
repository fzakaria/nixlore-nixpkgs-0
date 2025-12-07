From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.65 -> 2.4.66
Date: Sun, 07 Dec 2025 05:09:48 +0000
Message-ID: <467875.c3621616524@nixpkgs.nixlore.dev>
In-Reply-To: <467875@nixpkgs.nixlore.dev>
References: <467875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467875#issuecomment-3621616524
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467875`
Commit: [`edaa6c4e9221613459e17069aba0d4a3292ee0dd`](https://github.com/NixOS/nixpkgs/commit/edaa6c4e9221613459e17069aba0d4a3292ee0dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edaa6c4e9221613459e17069aba0d4a3292ee0dd..pull/467875/head))
Merge: [`cb80da254036878fe3cba62ccb30b78f0acb7e12`](https://github.com/NixOS/nixpkgs/commit/cb80da254036878fe3cba62ccb30b78f0acb7e12)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19998635635

---
### `x86_64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1
- haxe_4_3
- hxcpp

  :x: 3 packages failed to build:

- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- perl538Packages.libapreq2
- perlPackages.libapreq2 (perl540Packages.libapreq2)

  :white_check_mark: 75 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev, apacheHttpdPackages_2_4.apacheHttpd.dev, apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc, apacheHttpdPackages_2_4.apacheHttpd.doc, apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man, apacheHttpdPackages_2_4.apacheHttpd.man, apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- budgie-control-center
- budgie-control-center.debug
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
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe_4_0
- insync-nautilus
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
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perlPackages.GoferTransporthttp (perl540Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl540Packages.GoferTransporthttp.devdoc)
- perlPackages.mod_perl2 (perl540Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl540Packages.mod_perl2.devdoc)
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_python
<pre>config.status: creating scripts/mod_python
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
make[1]: Entering directory &#x27;/build/source/src&#x27;

Building mod_python.so.

/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/bin/apxs -I/build/source/src/include -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13 -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13   -c mod_python.c _apachemodule.c requestobject.c tableobject.c util.c serverobject.c connobject.c filterobject.c hlist.c hlistobject.c finfoobject.c version.c include/_apachemodule.h  include/filterobject.h  include/hlist.h include/mod_python.h  include/psp_flex.h include/psp_parser.h include/requestobject.h include/tableobject.h include/connobject.h include/finfoobject.h include/hlistobject.h include/mp_version.h include/_pspmodule.h  include/psp_string.h  include/serverobject.h include/util.h -L/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib -lpython3.13 -ldl  -lm
/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include  -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include   -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -I/build/source/src/include -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13 -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13  -c -o mod_python.lo mod_python.c &amp;&amp; touch mod_python.slo
/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include  -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include   -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -I/build/source/src/include -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13 -I/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/include/python3.13  -c -o _apachemodule.lo _apachemodule.c &amp;&amp; touch _apachemodule.slo
_apachemodule.c: In function &#x27;_apache_module_init&#x27;:
_apachemodule.c:857:5: error: implicit declaration of function &#x27;_PyImport_FixupExtensionObject&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  857 |     _PyImport_FixupExtensionObject(m, name, name
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
apxs:Error: Command failed with rc=65536
.
make[1]: *** [Makefile:57: mod_python.so] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:34: do_dso] Error 2</pre>

perl538Packages.libapreq2
<pre>/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include  -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include  -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include  -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include  -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/9z7wb8ccw0m1skjy2kks77j83v1p4j5m-apache-httpd-2.4.66-dev/include -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/071d63jsvdyvqnza6wvf2iyk69kvhzxa-apr-1.7.6/lib/libapr-1.la /nix/store/w442ijfjx1dhm6737k75agiybwq4fw6x-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/sjvssvb3839m2pl4rk4aaidhjwaz5qb1-apr-1.7.6-dev/include  -I/nix/store/52fy3y9zv2qzk6iwh9mrg4x50pbsndfd-apr-util-1.6.3-dev/include -I/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev/include -I/nix/store/704yjvnjc1jvr8hdvc4x034rlysmwg91-db-5.3.28-dev/include -I/nix/store/94j5bdf27k7f95hdw1ppqwggwxjw76jk-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/w442ijfjx1dhm6737k75agiybwq4fw6x-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib -L/nix/store/xrrdz9ryg5acvafws5s1dc2x0rb0y3ds-db-5.3.28/lib -L/nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib -L/nix/store/071d63jsvdyvqnza6wvf2iyk69kvhzxa-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib/libexpat.so -L/nix/store/w442ijfjx1dhm6737k75agiybwq4fw6x-apr-util-1.6.3/lib /nix/store/w442ijfjx1dhm6737k75agiybwq4fw6x-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/61i74yjkj9p1qphfl7018ja4sdwkipx0-openssl-3.6.0/lib -L/nix/store/xrrdz9ryg5acvafws5s1dc2x0rb0y3ds-db-5.3.28/lib -L/nix/store/jnjcxanszfrp8ln69wp0n9s237xbh7bz-expat-2.7.3/lib -L/nix/store/071d63jsvdyvqnza6wvf2iyk69kvhzxa-apr-1.7.6/lib /nix/store/071d63jsvdyvqnza6wvf2iyk69kvhzxa-apr-1.7.6/lib/libapr-1.so
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1
- haxe_4_3
- hxcpp

  :x: 3 packages failed to build:

- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
- perl538Packages.libapreq2
- perlPackages.libapreq2 (perl540Packages.libapreq2)

  :white_check_mark: 72 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev, apacheHttpdPackages_2_4.apacheHttpd.dev, apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc, apacheHttpdPackages_2_4.apacheHttpd.doc, apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man, apacheHttpdPackages_2_4.apacheHttpd.man, apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_auth_mellon (apacheHttpdPackages_2_4.mod_auth_mellon)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_dnssd (apacheHttpdPackages_2_4.mod_dnssd)
- apacheHttpdPackages.mod_fastcgi (apacheHttpdPackages_2_4.mod_fastcgi)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- budgie-control-center
- budgie-control-center.debug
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
- pantheon.file-roller-contract
- papers
- papers.dev
- papers.devdoc
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perlPackages.GoferTransporthttp (perl540Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl540Packages.GoferTransporthttp.devdoc)
- perlPackages.mod_perl2 (perl540Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl540Packages.mod_perl2.devdoc)
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `aarch64-linux`

apacheHttpdPackages.mod_python
<pre>config.status: creating scripts/mod_python
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash
make[1]: Entering directory &#x27;/build/source/src&#x27;

Building mod_python.so.

/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/bin/apxs -I/build/source/src/include -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13 -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13   -c mod_python.c _apachemodule.c requestobject.c tableobject.c util.c serverobject.c connobject.c filterobject.c hlist.c hlistobject.c finfoobject.c version.c include/_apachemodule.h  include/filterobject.h  include/hlist.h include/mod_python.h  include/psp_flex.h include/psp_parser.h include/requestobject.h include/tableobject.h include/connobject.h include/finfoobject.h include/hlistobject.h include/mp_version.h include/_pspmodule.h  include/psp_string.h  include/serverobject.h include/util.h -L/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/lib -lpython3.13 -ldl  -lm
/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include   -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -I/build/source/src/include -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13 -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13  -c -o mod_python.lo mod_python.c &amp;&amp; touch mod_python.slo
/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/share/build/libtool --silent --mode=compile gcc -prefer-pic   -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include   -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -I/build/source/src/include -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13 -I/nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/include/python3.13  -c -o _apachemodule.lo _apachemodule.c &amp;&amp; touch _apachemodule.slo
_apachemodule.c: In function &#x27;_apache_module_init&#x27;:
_apachemodule.c:857:5: error: implicit declaration of function &#x27;_PyImport_FixupExtensionObject&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  857 |     _PyImport_FixupExtensionObject(m, name, name
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
apxs:Error: Command failed with rc=65536
.
make[1]: *** [Makefile:57: mod_python.so] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:34: do_dso] Error 2</pre>

perl538Packages.libapreq2
<pre>libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include  -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib/libapr-1.la /nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
sh: write error: Broken pipe
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include  -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/nj50gkyx813dxvfmsg1q8m330hmf3h86-openssl-3.6.0/lib -L/nix/store/64jh6cdik4vc0v9mp1gsjs6sdp4s9g2f-db-5.3.28/lib -L/nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib -L/nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib/libexpat.so -L/nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib /nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/nj50gkyx813dxvfmsg1q8m330hmf3h86-openssl-3.6.0/lib -L/nix/store/64jh6cdik4vc0v9mp1gsjs6sdp4s9g2f-db-5.3.28/lib -L/nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib -L/nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib /nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib/libapr-1.so
/nix/store/w06ydhs1q0d9csz3qsfpi2jfbqs8zqnz-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>

perlPackages.libapreq2
<pre>/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include  -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include  -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/mf82z1jpq4d75xmxvmxqwcfjgljbacab-apache-httpd-2.4.66-dev/include -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib/libapr-1.la /nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/jriw16al0yvcxdrqxk86lbvkkb782zzr-apr-1.7.6-dev/include  -I/nix/store/4kbzgikry7mb7dhrbmq1ww1rhlr2jlm7-apr-util-1.6.3-dev/include -I/nix/store/pq8b7fb3282g68pmk14mbyi20qn6chid-openssl-3.6.0-dev/include -I/nix/store/g0rj1ywg31wh16qgcs55vay6q2xxxxmp-db-5.3.28-dev/include -I/nix/store/9nr7nhanl9h95zx4snpznqyjjk44lp50-expat-2.7.3-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/nj50gkyx813dxvfmsg1q8m330hmf3h86-openssl-3.6.0/lib -L/nix/store/64jh6cdik4vc0v9mp1gsjs6sdp4s9g2f-db-5.3.28/lib -L/nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib -L/nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib/libexpat.so -L/nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib /nix/store/6azdwdg1bxm1kmwddaw534gdlb0m1w1i-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/nj50gkyx813dxvfmsg1q8m330hmf3h86-openssl-3.6.0/lib -L/nix/store/64jh6cdik4vc0v9mp1gsjs6sdp4s9g2f-db-5.3.28/lib -L/nix/store/dkx1z3si8ixjaz80pjk0x455jk7ca5mm-expat-2.7.3/lib -L/nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib /nix/store/xiz2wcd69kbx6a80av7770rphmd91d0i-apr-1.7.6/lib/libapr-1.so
/nix/store/w06ydhs1q0d9csz3qsfpi2jfbqs8zqnz-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = false)

  :fast_forward: 12 packages marked as broken and skipped:

- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1
- haxe_4_3
- hxcpp

  :white_check_mark: 36 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev, apacheHttpdPackages_2_4.apacheHttpd.dev, apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc, apacheHttpdPackages_2_4.apacheHttpd.doc, apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man, apacheHttpdPackages_2_4.apacheHttpd.man, apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- haxe_4_0
- mapcache
- modsecurity_standalone
- modsecurity_standalone.nginx
- neko
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.libapreq2
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perlPackages.GoferTransporthttp (perl540Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl540Packages.GoferTransporthttp.devdoc)
- perlPackages.libapreq2 (perl540Packages.libapreq2)
- perlPackages.mod_perl2 (perl540Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl540Packages.mod_perl2.devdoc)

---
### `aarch64-darwin` (sandbox = false)

  :fast_forward: 12 packages marked as broken and skipped:

- haxe
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- haxePackages.hxcpp
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1
- haxe_4_3
- hxcpp

  :white_check_mark: 36 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
- apacheHttpd.dev (apacheHttpdPackages.apacheHttpd.dev, apacheHttpdPackages_2_4.apacheHttpd.dev, apacheHttpd_2_4.dev)
- apacheHttpd.doc (apacheHttpdPackages.apacheHttpd.doc, apacheHttpdPackages_2_4.apacheHttpd.doc, apacheHttpd_2_4.doc)
- apacheHttpd.man (apacheHttpdPackages.apacheHttpd.man, apacheHttpdPackages_2_4.apacheHttpd.man, apacheHttpd_2_4.man)
- apacheHttpdPackages.mod_ca (apacheHttpdPackages_2_4.mod_ca)
- apacheHttpdPackages.mod_crl (apacheHttpdPackages_2_4.mod_crl)
- apacheHttpdPackages.mod_cspnonce (apacheHttpdPackages_2_4.mod_cspnonce)
- apacheHttpdPackages.mod_csr (apacheHttpdPackages_2_4.mod_csr)
- apacheHttpdPackages.mod_itk (apacheHttpdPackages_2_4.mod_itk)
- apacheHttpdPackages.mod_jk (apacheHttpdPackages_2_4.mod_jk)
- apacheHttpdPackages.mod_mbtiles (apacheHttpdPackages_2_4.mod_mbtiles)
- apacheHttpdPackages.mod_ocsp (apacheHttpdPackages_2_4.mod_ocsp)
- apacheHttpdPackages.mod_perl (apacheHttpdPackages_2_4.mod_perl)
- apacheHttpdPackages.mod_pkcs12 (apacheHttpdPackages_2_4.mod_pkcs12)
- apacheHttpdPackages.mod_scep (apacheHttpdPackages_2_4.mod_scep)
- apacheHttpdPackages.mod_spkac (apacheHttpdPackages_2_4.mod_spkac)
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- apacheHttpdPackages.subversion.dev (apacheHttpdPackages_2_4.subversion.dev)
- apacheHttpdPackages.subversion.man (apacheHttpdPackages_2_4.subversion.man)
- haxe_4_0
- mapcache
- modsecurity_standalone
- modsecurity_standalone.nginx
- neko
- perl538Packages.GoferTransporthttp
- perl538Packages.GoferTransporthttp.devdoc
- perl538Packages.libapreq2
- perl538Packages.mod_perl2
- perl538Packages.mod_perl2.devdoc
- perlPackages.GoferTransporthttp (perl540Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl540Packages.GoferTransporthttp.devdoc)
- perlPackages.libapreq2 (perl540Packages.libapreq2)
- perlPackages.mod_perl2 (perl540Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl540Packages.mod_perl2.devdoc)
