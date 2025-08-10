From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] apacheHttpd: 2.6.62 -> 2.6.65
Date: Sun, 10 Aug 2025 17:28:22 +0000
Message-ID: <431944.r3103695173@nixpkgs.nixlore.dev>
In-Reply-To: <431944@nixpkgs.nixlore.dev>
References: <431944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431944#pullrequestreview-3103695173
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Also confirmed on Linux aarch64.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431944`
Commit: `4316862eeb5c271cecbc1f4baf269ca20f83755c`

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- haxe (haxe_4_3)
- haxePackages.format
- haxePackages.heaps
- haxePackages.hlopenal
- haxePackages.hlsdl
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- neko
- perl538Packages.libapreq2
- perl540Packages.libapreq2

  :white_check_mark: 71 packages built:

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
- apacheHttpdPackages.mod_python (apacheHttpdPackages_2_4.mod_python)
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
- perl540Packages.GoferTransporthttp
- perl540Packages.GoferTransporthttp.devdoc
- perl540Packages.mod_perl2
- perl540Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `aarch64-linux`

neko
<pre>List
Array
Core
String
Buffer
IO
WebServer
Hashtbl
Lexer
LexEngine
Stack
Reflect
Args
Net
[ 95%] Generating nekotools.c
[ 96%] Building C object CMakeFiles/nekotools.dir/nekotools.c.o
[ 97%] Linking C executable bin/nekotools
[ 97%] Built target nekotools
[ 97%] Built target nekoml.std
make: *** [Makefile:156: all] Error 2</pre>

perl538Packages.libapreq2
<pre>/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/ys15xvy7lbyxhnxh33p5cvm9bjl0hvdv-apache-httpd-2.4.65-dev/include  -I/nix/store/akfrvdp8fdq62vkrzmj6m8c9z7dsq5xa-apr-1.7.5-dev/include  -I/nix/store/ahxqwzmsl1x6d1l7gzw6rs0syavaz145-apr-util-1.6.3-dev/include -I/nix/store/09425xsfjnj6brdnz5xvw9mmvzc0qi7s-openssl-3.4.2-dev/include -I/nix/store/s38njq0ny9sid0m36h7d6a40mk37z62n-db-5.3.28-dev/include -I/nix/store/d54mpp0jgnll4p0amrgpqq4rnzpkw7m0-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/ys15xvy7lbyxhnxh33p5cvm9bjl0hvdv-apache-httpd-2.4.65-dev/include -I/nix/store/akfrvdp8fdq62vkrzmj6m8c9z7dsq5xa-apr-1.7.5-dev/include -I/nix/store/ahxqwzmsl1x6d1l7gzw6rs0syavaz145-apr-util-1.6.3-dev/include -I/nix/store/09425xsfjnj6brdnz5xvw9mmvzc0qi7s-openssl-3.4.2-dev/include -I/nix/store/s38njq0ny9sid0m36h7d6a40mk37z62n-db-5.3.28-dev/include -I/nix/store/d54mpp0jgnll4p0amrgpqq4rnzpkw7m0-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/ys15xvy7lbyxhnxh33p5cvm9bjl0hvdv-apache-httpd-2.4.65-dev/include  -I/nix/store/akfrvdp8fdq62vkrzmj6m8c9z7dsq5xa-apr-1.7.5-dev/include  -I/nix/store/ahxqwzmsl1x6d1l7gzw6rs0syavaz145-apr-util-1.6.3-dev/include -I/nix/store/09425xsfjnj6brdnz5xvw9mmvzc0qi7s-openssl-3.4.2-dev/include -I/nix/store/s38njq0ny9sid0m36h7d6a40mk37z62n-db-5.3.28-dev/include -I/nix/store/d54mpp0jgnll4p0amrgpqq4rnzpkw7m0-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/ys15xvy7lbyxhnxh33p5cvm9bjl0hvdv-apache-httpd-2.4.65-dev/include -I/nix/store/akfrvdp8fdq62vkrzmj6m8c9z7dsq5xa-apr-1.7.5-dev/include -I/nix/store/ahxqwzmsl1x6d1l7gzw6rs0syavaz145-apr-util-1.6.3-dev/include -I/nix/store/09425xsfjnj6brdnz5xvw9mmvzc0qi7s-openssl-3.4.2-dev/include -I/nix/store/s38njq0ny9sid0m36h7d6a40mk37z62n-db-5.3.28-dev/include -I/nix/store/d54mpp0jgnll4p0amrgpqq4rnzpkw7m0-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/0fazg9lqa31s1rx4jshd5zrgf942kh3x-apr-1.7.5/lib/libapr-1.la /nix/store/98k1hx08am4m8hvv9aarn72g4vlaafvw-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/akfrvdp8fdq62vkrzmj6m8c9z7dsq5xa-apr-1.7.5-dev/include  -I/nix/store/ahxqwzmsl1x6d1l7gzw6rs0syavaz145-apr-util-1.6.3-dev/include -I/nix/store/09425xsfjnj6brdnz5xvw9mmvzc0qi7s-openssl-3.4.2-dev/include -I/nix/store/s38njq0ny9sid0m36h7d6a40mk37z62n-db-5.3.28-dev/include -I/nix/store/d54mpp0jgnll4p0amrgpqq4rnzpkw7m0-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/s68ja06r60xbs51k8lrdciva4di46y61-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/98k1hx08am4m8hvv9aarn72g4vlaafvw-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/lvrhjq814a273b4c30iym9f9ly2v2mjx-openssl-3.4.2/lib -L/nix/store/8fsgyrrqp6brrj35l7ma3g9nsgklr1qh-db-5.3.28/lib -L/nix/store/cwiglb4p8lg667lv2yxv4rbfszsip3lw-expat-2.7.1/lib -L/nix/store/0fazg9lqa31s1rx4jshd5zrgf942kh3x-apr-1.7.5/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/cwiglb4p8lg667lv2yxv4rbfszsip3lw-expat-2.7.1/lib/libexpat.so -L/nix/store/98k1hx08am4m8hvv9aarn72g4vlaafvw-apr-util-1.6.3/lib /nix/store/98k1hx08am4m8hvv9aarn72g4vlaafvw-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/lvrhjq814a273b4c30iym9f9ly2v2mjx-openssl-3.4.2/lib -L/nix/store/8fsgyrrqp6brrj35l7ma3g9nsgklr1qh-db-5.3.28/lib -L/nix/store/cwiglb4p8lg667lv2yxv4rbfszsip3lw-expat-2.7.1/lib -L/nix/store/0fazg9lqa31s1rx4jshd5zrgf942kh3x-apr-1.7.5/lib /nix/store/0fazg9lqa31s1rx4jshd5zrgf942kh3x-apr-1.7.5/lib/libapr-1.so
/nix/store/ll82pfjsgww6cmi7mazcpsbv4b1szd9b-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
