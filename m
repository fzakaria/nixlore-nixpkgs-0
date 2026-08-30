From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprutil: 1.6.3 -> 1.6.5
Date: Sun, 30 Aug 2026 19:38:42 +0000
Message-ID: <550317.r5061722840@nixpkgs.nixlore.dev>
In-Reply-To: <550317@nixpkgs.nixlore.dev>
References: <550317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550317#pullrequestreview-5061722840
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Build failures are unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550317`
Commit: `a391d005112dd690513a2039229ceed527f96775`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- davinci-resolve-studio
- python313Packages.pysvn
- python313Packages.rbtools
- python314Packages.pysvn
- python314Packages.rbtools

  :white_check_mark: 96 packages built:

- apacheHttpd (apacheHttpdPackages.apacheHttpd, apacheHttpdPackages_2_4.apacheHttpd, apacheHttpd_2_4)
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
- aprutil
- cabal2nix
- chickenPackages_5.chickenEggs.pseudo-meta-egg-info
- chickenPackages_5.chickenEggs.qwiki
- chickenPackages_5.chickenEggs.svn-client
- chickenPackages_5.chickenEggs.svnwiki2html
- cinnamon-gsettings-overrides
- code-nautilus
- collision
- davinci-resolve
- dropbox-cli
- eiciel
- file-roller
- git-doc (gitFull)
- gitSVN
- gnome-control-center
- gnome-terminal
- gnome-user-share
- gnomeExtensions.desktop-icons-ng-ding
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
- hydra
- ikiwiki-full
- insync-nautilus
- kdePackages.kdev-php
- kdePackages.kdev-python
- kdePackages.kdevelop
- log4cxx
- luarocks-packages-updater
- mapcache
- mate-user-share
- miktex
- modsecurity_standalone
- nautilus
- nautilus-open-any-terminal
- nautilus-open-in-blackbox
- nautilus-python
- neko
- nemo-fileroller
- nemo-with-extensions
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-update-source
- pantheon.file-roller-contract
- papers
- patroni
- perlPackages.GoferTransporthttp (perl5Packages.GoferTransporthttp)
- perlPackages.SVNSimple (perl5Packages.SVNSimple)
- perlPackages.libapreq2 (perl5Packages.libapreq2)
- perlPackages.mod_perl2 (perl5Packages.mod_perl2)
- phosh
- phosh-mobile-settings
- python313Packages.ydiff
- python314Packages.ydiff
- rapidsvn
- redwax-tool
- serf
- subversion
- subversionClient
- svn-all-fast-export
- svn2git
- thcrap-steam-proton-wrapper
- themechanger
- vcs2l
- weblate
- wp4nix
- ydiff
