From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aprutil: unbreak Darwin/LLVM compilation, unvendor patch
Date: Sat, 25 Apr 2026 23:07:13 +0000
Message-ID: <513395.c4320770354@nixpkgs.nixlore.dev>
In-Reply-To: <513395@nixpkgs.nixlore.dev>
References: <513395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513395#issuecomment-4320770354
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513395`
Commit: `c4ab7684495355d7b721157e70482021a2f05c51`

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

  :x: 7 packages failed to build:

- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- python313Packages.rbtools
- python313Packages.rbtools.dist
- python314Packages.rbtools
- python314Packages.rbtools.dist

  :white_check_mark: 134 packages built:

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
- aprutil
- aprutil.dev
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
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe_4_0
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
- mate-user-share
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
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl5Packages.GoferTransporthttp.devdoc)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl5Packages.mod_perl2.devdoc)
- phosh
- phosh-mobile-settings
- python313Packages.pysvn
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.pysvn
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- redwax-tool
- serf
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
- vcs2l
- vcs2l.dist
- weblate
- weblate.dist
- weblate.static
- wp4nix
- xsecurelock
- zkfuse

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

  :x: 7 packages failed to build:

- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- python313Packages.rbtools
- python313Packages.rbtools.dist
- python314Packages.rbtools
- python314Packages.rbtools.dist

  :white_check_mark: 129 packages built:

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
- aprutil
- aprutil.dev
- cabal2nix
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- eiciel
- eiciel.nautilusExtension
- file-roller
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
- gnomeExtensions.desktop-icons-ng-ding
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- haxe_4_0
- hydra
- hydra.doc
- ikiwiki-full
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
- mate-user-share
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
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl5Packages.GoferTransporthttp.devdoc)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl5Packages.mod_perl2.devdoc)
- phosh
- phosh-mobile-settings
- python313Packages.pysvn
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.pysvn
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- redwax-tool
- serf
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
- vcs2l
- vcs2l.dist
- weblate
- weblate.dist
- weblate.static
- wp4nix
- xsecurelock
- zkfuse

---
### `x86_64-darwin`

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

  :x: 6 packages failed to build:

- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- python313Packages.rbtools
- python313Packages.rbtools.dist
- python314Packages.rbtools
- python314Packages.rbtools.dist

  :white_check_mark: 63 packages built:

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
- aprutil
- aprutil.dev
- cabal2nix
- git-doc (git-doc.doc, gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- haxe_4_0
- log4cxx
- luarocks-packages-updater
- luarocks-packages-updater.dist
- modsecurity_standalone
- modsecurity_standalone.nginx
- neko
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl5Packages.GoferTransporthttp.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl5Packages.mod_perl2.devdoc)
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- redwax-tool
- serf
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- vcs2l
- vcs2l.dist
- wp4nix

---
### `aarch64-darwin`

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

  :x: 6 packages failed to build:

- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.SVNSimple.devdoc (perl5Packages.SVNSimple.devdoc)
- python313Packages.rbtools
- python313Packages.rbtools.dist
- python314Packages.rbtools
- python314Packages.rbtools.dist

  :white_check_mark: 64 packages built:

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
- aprutil
- aprutil.dev
- cabal2nix
- git-doc (git-doc.doc, gitFull.doc)
- gitFull
- gitSVN
- gitSVN.doc
- haxe_4_0
- log4cxx
- luarocks-packages-updater
- luarocks-packages-updater.dist
- mapcache
- modsecurity_standalone
- modsecurity_standalone.nginx
- neko
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- nix-update-source.dist
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.GoferTransporthttp.devdoc (perl5Packages.GoferTransporthttp.devdoc)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- perlPackages.mod_perl2.devdoc (perl5Packages.mod_perl2.devdoc)
- ydiff (python313Packages.ydiff)
- ydiff.dist (python313Packages.ydiff.dist)
- python314Packages.ydiff
- python314Packages.ydiff.dist
- rapidsvn
- redwax-tool
- serf
- subversion
- subversion.dev
- subversion.man
- subversionClient
- subversionClient.dev
- subversionClient.man
- svn-all-fast-export
- svn2git
- svnfs
- vcs2l
- vcs2l.dist
- wp4nix

---

Error logs: `x86_64-linux`

perlPackages.SVNSimple
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/21b7v0wbk3lx43spnjg80w9n5bwvsm4p-SVN-Simple-0.28.tar.gz
source root is SVN-Simple-0.28
setting SOURCE_DATE_EPOCH to timestamp 1260231483 of file &quot;SVN-Simple-0.28/META.yml&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching ./t/1edit.t...
patching ./Makefile.PL...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for SVN::Simple::Edit
Writing MYMETA.yml and MYMETA.json
/nix/store/119w10l5ic8izi6igxqpq0wdmccs9mbc-builder.sh: line 10:    57 Segmentation fault         (core dumped) perl Makefile.PL AR=&quot;$AR&quot; FULL_AR=&quot;$AR&quot; CC=&quot;$CC&quot; LD=&quot;$CC&quot; CPPRUN=&quot;$CPPRUN&quot; PREFIX=$out INSTALLDIRS=site &quot;${flagsArray[@]}&quot; PERL=$(type -P perl) FULLPERL=\&quot;$fullperl/bin/perl\&quot;</pre>

perlPackages.libapreq2
<pre>/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/9r3k6pqd07pm77ssfh43bfm2wk5fibsn-apache-httpd-2.4.66-dev/include  -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include  -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o handle.lo handle.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/9r3k6pqd07pm77ssfh43bfm2wk5fibsn-apache-httpd-2.4.66-dev/include -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c handle.c  -fPIC -DPIC -o .libs/handle.o
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../../include  -I/nix/store/9r3k6pqd07pm77ssfh43bfm2wk5fibsn-apache-httpd-2.4.66-dev/include  -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include  -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o filter.lo filter.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../../include -I/nix/store/9r3k6pqd07pm77ssfh43bfm2wk5fibsn-apache-httpd-2.4.66-dev/include -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c filter.c  -fPIC -DPIC -o .libs/filter.o
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../../libtool  --tag=CC   --mode=link gcc  -g -O2 -export-dynamic -module -avoid-version `/build/libapreq2-2.17/apreq2-config --link-libtool --libs`  /nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib/libapr-1.la /nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib/libaprutil-1.la  -o mod_apreq2.la -rpath `apxs -q LIBEXECDIR` handle.lo filter.lo
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;mod_apreq2.la&quot; &amp;&amp; ln -s &quot;../mod_apreq2.la&quot; &quot;mod_apreq2.la&quot; )
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module/apache2&#x27;
make[2]: Entering directory &#x27;/build/libapreq2-2.17/module&#x27;
gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/mf1x2gc0jaqicpzx7m00lgcy5i0v1hh5-apr-1.7.6-dev/include  -I/nix/store/p5sk71aw6z1jq0b14wa9jjlsrky8b2x6-apr-util-1.6.3-dev/include -I/nix/store/dy64cxaygvmjfznysgxk501yds8jij6s-openssl-3.6.1-dev/include -I/nix/store/2csk0i7043ag156gr31v22rkihiyr3kk-db-5.3.28-dev/include -I/nix/store/fh7mrqx8h83rqxpkn5vywr30g7pb0pcz-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o test_cgi.o test_cgi.c
/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 `/build/libapreq2-2.17/apreq2-config --link-libtool`  -L/nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib -laprutil-1 -L/nix/store/wbyqkb1vpm41s4jb8pv0i9h4jv08xdrv-openssl-3.6.1/lib -L/nix/store/w4laxzma2nr0spvc7qjz0dibaziybwas-db-5.3.28/lib -L/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib -L/nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib -lapr-1  -o test_cgi test_cgi.o
/build/libapreq2-2.17/apreq2-config: line 33: grep: not found
libtool: link: gcc -g -O2 -o .libs/test_cgi test_cgi.o  /build/libapreq2-2.17/library/.libs/libapreq2.so -lpthread /nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib/libexpat.so -L/nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib /nix/store/pxz2mi0nf2ppvdhr7iwca527p29a87ic-apr-util-1.6.3/lib/libaprutil-1.so -L/nix/store/wbyqkb1vpm41s4jb8pv0i9h4jv08xdrv-openssl-3.6.1/lib -L/nix/store/w4laxzma2nr0spvc7qjz0dibaziybwas-db-5.3.28/lib -L/nix/store/pa6n8nrmgq8jswk2pkrl5qprcls1r0ch-expat-2.7.5/lib -L/nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib /nix/store/maf7rpmsjxw2hv3434vpg90pjmrq7iai-apr-1.7.6/lib/libapr-1.so
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: cannot find /build/libapreq2-2.17/library/.libs/libapreq2.so: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [Makefile:411: test_cgi] Error 1
make[2]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make[1]: *** [Makefile:461: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/libapreq2-2.17/module&#x27;
make: *** [Makefile:500: all-recursive] Error 1</pre>

python313Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /build/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /build/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 11.10s =====</pre>

python314Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /build/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /build/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 11.54s =====</pre>

---

Error logs: `aarch64-linux`

perlPackages.SVNSimple
<pre>lsof: WARNING: can&#x27;t stat() tracefs file system /sys/kernel/debug/tracing
      Output information may be incomplete.
Running phase: unpackPhase
unpacking source archive /nix/store/21b7v0wbk3lx43spnjg80w9n5bwvsm4p-SVN-Simple-0.28.tar.gz
source root is SVN-Simple-0.28
setting SOURCE_DATE_EPOCH to timestamp 1260231483 of file &quot;SVN-Simple-0.28/META.yml&quot;
Running phase: patchPhase
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching ./t/1edit.t...
patching ./Makefile.PL...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for SVN::Simple::Edit
Writing MYMETA.yml and MYMETA.json
/nix/store/119w10l5ic8izi6igxqpq0wdmccs9mbc-builder.sh: line 10:    57 Segmentation fault         (core dumped) perl Makefile.PL AR=&quot;$AR&quot; FULL_AR=&quot;$AR&quot; CC=&quot;$CC&quot; LD=&quot;$CC&quot; CPPRUN=&quot;$CPPRUN&quot; PREFIX=$out INSTALLDIRS=site &quot;${flagsArray[@]}&quot; PERL=$(type -P perl) FULLPERL=\&quot;$fullperl/bin/perl\&quot;</pre>

perlPackages.libapreq2
<pre>/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o parser.lo parser.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c parser.c  -fPIC -DPIC -o .libs/parser.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o parser_urlencoded.lo parser_urlencoded.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c parser_urlencoded.c  -fPIC -DPIC -o .libs/parser_urlencoded.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o parser_header.lo parser_header.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c parser_header.c  -fPIC -DPIC -o .libs/parser_header.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o parser_multipart.lo parser_multipart.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c parser_multipart.c  -fPIC -DPIC -o .libs/parser_multipart.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o module.lo module.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c module.c  -fPIC -DPIC -o .libs/module.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o module_custom.lo module_custom.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c module_custom.c  -fPIC -DPIC -o .libs/module_custom.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o module_cgi.lo module_cgi.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c module_cgi.c  -fPIC -DPIC -o .libs/module_cgi.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I../include  -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include  -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE  -g -O2 -c -o error.lo error.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I../include -I/nix/store/rgxajkl9d78b7pb8x8dzkizaxb8ln1p2-apr-1.7.6-dev/include -I/nix/store/fax07nz31y96d2xnvf9pk90awr8xsild-apr-util-1.6.3-dev/include -I/nix/store/y6nir2d88sd6qdmnabrhxpw2zhmkvd3y-openssl-3.6.1-dev/include -I/nix/store/hj3rrfcsb7pchy7641wicf6gw8ih9zy7-db-5.3.28-dev/include -I/nix/store/1x89flbcv9lh28vm5lv6pb764wdvhz4s-expat-2.7.5-dev/include -DLINUX -D_REENTRANT -D_GNU_SOURCE -g -O2 -c error.c  -fPIC -DPIC -o .libs/error.o
/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2 -version-info 11:1:8  /nix/store/i7qbyw9lxxrpq54070kv4ijc3zbilwqz-apr-1.7.6/lib/libapr-1.la /nix/store/fyjqfpnsz8jwdd93ai5jgf3lvq6iq50h-apr-util-1.6.3/lib/libaprutil-1.la  -lpthread -lexpat  -o libapreq2.la -rpath /nix/store/1lwxkcfj1nn672z7728x57wdfmwbhcw1-perl5.42.0-libapreq2-2.17/lib util.lo version.lo cookie.lo param.lo parser.lo parser_urlencoded.lo parser_header.lo parser_multipart.lo module.lo module_custom.lo module_cgi.lo error.lo
libtool: link: (cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libapreq2.so.3&quot; &amp;&amp; ln -s &quot;libapreq2.so.3.8.1&quot; &quot;libapreq2.so.3&quot;)
libtool: link: (cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libapreq2.so&quot; &amp;&amp; ln -s &quot;libapreq2.so.3.8.1&quot; &quot;libapreq2.so&quot;)
libtool: link: ( cd &quot;.libs&quot; &amp;&amp; rm -f &quot;libapreq2.la&quot; &amp;&amp; ln -s &quot;../libapreq2.la&quot; &quot;liba</pre>

python313Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /build/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /build/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 15.29s =====</pre>

python314Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /build/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /build/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 15.34s =====</pre>

---

Error logs: `x86_64-darwin`

perlPackages.SVNSimple
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/21b7v0wbk3lx43spnjg80w9n5bwvsm4p-SVN-Simple-0.28.tar.gz
source root is SVN-Simple-0.28
setting SOURCE_DATE_EPOCH to timestamp 1260231483 of file &quot;SVN-Simple-0.28/META.yml&quot;
Running phase: patchPhase
patching script interpreter paths in .
Running phase: configurePhase
patching ./t/1edit.t...
patching ./Makefile.PL...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for SVN::Simple::Edit
Writing MYMETA.yml and MYMETA.json
/nix/store/119w10l5ic8izi6igxqpq0wdmccs9mbc-builder.sh: line 10: 10203 Segmentation fault: 11     perl Makefile.PL AR=&quot;$AR&quot; FULL_AR=&quot;$AR&quot; CC=&quot;$CC&quot; LD=&quot;$CC&quot; CPPRUN=&quot;$CPPRUN&quot; PREFIX=$out INSTALLDIRS=site &quot;${flagsArray[@]}&quot; PERL=$(type -P perl) FULLPERL=\&quot;$fullperl/bin/perl\&quot;</pre>

python313Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /nix/var/nix/builds/nix-16368-2070554135/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /nix/var/nix/builds/nix-16368-2070554135/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 53.29s =====</pre>

python314Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /nix/var/nix/builds/nix-16816-2528801139/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /nix/var/nix/builds/nix-16816-2528801139/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 51.67s =====</pre>

---

Error logs: `aarch64-darwin`

perlPackages.SVNSimple
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/21b7v0wbk3lx43spnjg80w9n5bwvsm4p-SVN-Simple-0.28.tar.gz
source root is SVN-Simple-0.28
setting SOURCE_DATE_EPOCH to timestamp 1260231483 of file &quot;SVN-Simple-0.28/META.yml&quot;
Running phase: patchPhase
patching script interpreter paths in .
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching ./t/1edit.t...
patching ./Makefile.PL...
Checking if your kit is complete...
Looks good
Generating a Unix-style Makefile
Writing Makefile for SVN::Simple::Edit
Writing MYMETA.yml and MYMETA.json
/nix/store/119w10l5ic8izi6igxqpq0wdmccs9mbc-builder.sh: line 10: 10267 Segmentation fault: 11     perl Makefile.PL AR=&quot;$AR&quot; FULL_AR=&quot;$AR&quot; CC=&quot;$CC&quot; LD=&quot;$CC&quot; CPPRUN=&quot;$CPPRUN&quot; PREFIX=$out INSTALLDIRS=site &quot;${flagsArray[@]}&quot; PERL=$(type -P perl) FULLPERL=\&quot;$fullperl/bin/perl\&quot;</pre>

python313Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /nix/var/nix/builds/nix-11444-2408346328/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /nix/var/nix/builds/nix-11444-2408346328/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 19.20s =====</pre>

python314Packages.rbtools
<pre>    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_path
  /nix/var/nix/builds/nix-10311-2429186526/source/rbtools/diffs/tests/test_patch.py:62: RemovedInRBTools70Warning: PatchAuthor.fullname is deprecated. Please use PatchAuthor.full_name instead. This will be removed in RBTools 7.
    self.assertEqual(author.fullname, &#x27;Test User&#x27;)

rbtools/diffs/tests/test_patch.py::PatchTests::test_init_with_prefix_level_invalid_string
  /nix/var/nix/builds/nix-10311-2429186526/source/rbtools/diffs/tests/test_patch.py:100: RemovedInRBTools70Warning: prefix_level must be an integer, not a string. Support for string prefix levels will be removed in RBTools 7.
    Patch(author=PatchAuthor(full_name=&#x27;Test User&#x27;,

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_deletes - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_exclude_patterns - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_multiple_commits - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_diff_with_spaces_in_filename - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_get_repository_info - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
ERROR rbtools/clients/tests/test_git.py::GitSubversionClientTests::test_parse_revision_spec_no_args - rbtools.utils.process.RunProcessError: Unexpected error executing the comma...
==== 786 passed, 99 skipped, 7 deselected, 26 warnings, 7 errors in 21.79s =====</pre>
