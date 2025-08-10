From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] apacheHttpd: 2.6.62 -> 2.6.65
Date: Sun, 10 Aug 2025 17:27:03 +0000
Message-ID: <431944.r3103694828@nixpkgs.nixlore.dev>
In-Reply-To: <431944@nixpkgs.nixlore.dev>
References: <431944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431944#pullrequestreview-3103694828
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No unexpected build failure, tests succeed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431944`
Commit: `4316862eeb5c271cecbc1f4baf269ca20f83755c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- perl538Packages.libapreq2
- perl540Packages.libapreq2

  :white_check_mark: 86 packages built:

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
- perl540Packages.GoferTransporthttp
- perl540Packages.GoferTransporthttp.devdoc
- perl540Packages.mod_perl2
- perl540Packages.mod_perl2.devdoc
- phosh
- phosh-mobile-settings
- themechanger
- xsecurelock

---

Error logs: `x86_64-linux`

perl538Packages.libapreq2
<pre>/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/8n2d9qkpmc7xb2wfy35qsbg0z5fs0jix-apache-httpd-2.4.65-dev/include  -I/nix/store/k93pvnnpibcsldbn0r0zk1dm40cy1ryp-apr-1.7.5-dev/include  -I/nix/store/nrxr1nrc7scqy4lhw550db3f5wdiw4jp-apr-util-1.6.3-dev/include -I/nix/store/wr6qvslzqrd3rsf2mw0ssxwmyi2sqjdh-openssl-3.4.2-dev/include -I/nix/store/w0g1ijrkwwkrp9n9wpmr8wa3zlfwdvqi-db-5.3.28-dev/include -I/nix/store/90pgdy6ayf98c8z6mcgir2p517121b9z-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/8n2d9qkpmc7xb2wfy35qsbg0z5fs0jix-apache-httpd-2.4.65-dev/include -I/nix/store/k93pvnnpibcsldbn0r0zk1dm40cy1ryp-apr-1.7.5-dev/include -I/nix/store/nrxr1nrc7scqy4lhw550db3f5wdiw4jp-apr-util-1.6.3-dev/include -I/nix/store/wr6qvslzqrd3rsf2mw0ssxwmyi2sqjdh-openssl-3.4.2-dev/include -I/nix/store/w0g1ijrkwwkrp9n9wpmr8wa3zlfwdvqi-db-5.3.28-dev/include -I/nix/store/90pgdy6ayf98c8z6mcgir2p517121b9z-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/8n2d9qkpmc7xb2wfy35qsbg0z5fs0jix-apache-httpd-2.4.65-dev/include  -I/nix/store/k93pvnnpibcsldbn0r0zk1dm40cy1ryp-apr-1.7.5-dev/include  -I/nix/store/nrxr1nrc7scqy4lhw550db3f5wdiw4jp-apr-util-1.6.3-dev/include -I/nix/store/wr6qvslzqrd3rsf2mw0ssxwmyi2sqjdh-openssl-3.4.2-dev/include -I/nix/store/w0g1ijrkwwkrp9n9wpmr8wa3zlfwdvqi-db-5.3.28-dev/include -I/nix/store/90pgdy6ayf98c8z6mcgir2p517121b9z-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/8n2d9qkpmc7xb2wfy35qsbg0z5fs0jix-apache-httpd-2.4.65-dev/include -I/nix/store/k93pvnnpibcsldbn0r0zk1dm40cy1ryp-apr-1.7.5-dev/include -I/nix/store/nrxr1nrc7scqy4lhw550db3f5wdiw4jp-apr-util-1.6.3-dev/include -I/nix/store/wr6qvslzqrd3rsf2mw0ssxwmyi2sqjdh-openssl-3.4.2-dev/include -I/nix/store/w0g1ijrkwwkrp9n9wpmr8wa3zlfwdvqi-db-5.3.28-dev/include -I/nix/store/90pgdy6ayf98c8z6mcgir2p517121b9z-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/3asfdcpxd5xlbfa9f59pl5d20zi706yv-apr-1.7.5/lib/libapr-1.la /nix/store/70hanhyhr7cbsqlk8knxvq1qzy7bmviy-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 34: grep: command not found
libtool: link: ( cd ".libs" && rm -f "mod_apreq2.la" && ln -s "../mod_apreq2.la" "mod_apreq2.la" )
make[2]: Leaving directory '/build/libapreq2-2.17/module/apache2'
make[2]: Entering directory '/build/libapreq2-2.17/module'
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/k93pvnnpibcsldbn0r0zk1dm40cy1ryp-apr-1.7.5-dev/include  -I/nix/store/nrxr1nrc7scqy4lhw550db3f5wdiw4jp-apr-util-1.6.3-dev/include -I/nix/store/wr6qvslzqrd3rsf2mw0ssxwmyi2sqjdh-openssl-3.4.2-dev/include -I/nix/store/w0g1ijrkwwkrp9n9wpmr8wa3zlfwdvqi-db-5.3.28-dev/include -I/nix/store/90pgdy6ayf98c8z6mcgir2p517121b9z-expat-2.7.1-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/70hanhyhr7cbsqlk8knxvq1qzy7bmviy-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/adh72qn1r2c4nflkgkv3sdv7aag0p9z5-openssl-3.4.2/lib -L/nix/store/wwk19x7ccylmqnnsbcaxlh2hnjwgjcxq-db-5.3.28/lib -L/nix/store/070s6fml7n4g0c2n32bzydc06955b6ab-expat-2.7.1/lib -L/nix/store/3asfdcpxd5xlbfa9f59pl5d20zi706yv-apr-1.7.5/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 34: grep: command not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/070s6fml7n4g0c2n32bzydc06955b6ab-expat-2.7.1/lib/libexpat.so -L/nix/store/70hanhyhr7cbsqlk8knxvq1qzy7bmviy-apr-util-1.6.3/lib /nix/store/70hanhyhr7cbsqlk8knxvq1qzy7bmviy-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/adh72qn1r2c4nflkgkv3sdv7aag0p9z5-openssl-3.4.2/lib -L/nix/store/wwk19x7ccylmqnnsbcaxlh2hnjwgjcxq-db-5.3.28/lib -L/nix/store/070s6fml7n4g0c2n32bzydc06955b6ab-expat-2.7.1/lib -L/nix/store/3asfdcpxd5xlbfa9f59pl5d20zi706yv-apr-1.7.5/lib /nix/store/3asfdcpxd5xlbfa9f59pl5d20zi706yv-apr-1.7.5/lib/libapr-1.so
/nix/store/ap35np2bkwaba3rxs3qlxpma57n2awyb-binutils-2.44/bin/ld: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory '/build/libapreq2-2.17/module'
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory '/build/libapreq2-2.17/module'
make: *** [Makefile:500: all-recursive] Error 1</pre>
