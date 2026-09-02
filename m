From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] aprutil: 1.6.3 -> 1.6.5
Date: Wed, 02 Sep 2026 15:32:08 +0000
Message-ID: <558148.r5091713153@nixpkgs.nixlore.dev>
In-Reply-To: <558148@nixpkgs.nixlore.dev>
References: <558148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558148#pullrequestreview-5091713153
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the build failure I got is unrelated to the change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558148`
Commit: `da43d186b33013f433d0ca4696a81761f9a65655`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

  :white_check_mark: 94 packages built:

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
- apacheHttpdPackages.mod_timestamp (apacheHttpdPackages_2_4.mod_timestamp)
- apacheHttpdPackages.mod_wsgi3 (apacheHttpdPackages_2_4.mod_wsgi3)
- apacheHttpdPackages.subversion (apacheHttpdPackages_2_4.subversion)
- aprutil
- cabal2nix
- cinnamon-gsettings-overrides
- code-nautilus
- collision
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
- python313Packages.pysvn
- python313Packages.rbtools
- ydiff (python313Packages.ydiff)
- python314Packages.pysvn
- python314Packages.rbtools
- python314Packages.ydiff
- rapidsvn
- redwax-tool
- serf
- subversion
- subversionClient
- svn-all-fast-export
- svn2git
- svnfs
- thcrap-steam-proton-wrapper
- themechanger
- vcs2l
- weblate
- wp4nix
- xsecurelock
- zkfuse

---

apacheHttpdPackages.mod_tile
<pre>	 13 - render_expired_sock_file (Timeout)
	 14 - render_expired_config_sock_file (Timeout)
	 17 - render_list_sock_file (Timeout)
	 18 - render_list_config_sock_file (Timeout)
	 19 - render_list_stdin_sock_file (Timeout)
	 20 - render_list_stdin_config_sock_file (Timeout)
	 21 - render_old_sock_file (Timeout)
	 22 - render_old_config_sock_file (Timeout)
	 23 - render_old_config_timestamp_sock_file (Timeout)
	 34 - render_expired_tcp_file (Timeout)
	 35 - render_expired_config_tcp_file (Timeout)
	 38 - render_list_tcp_file (Timeout)
	 39 - render_list_config_tcp_file (Timeout)
	 40 - render_list_stdin_tcp_file (Timeout)
	 41 - render_list_stdin_config_tcp_file (Timeout)
	 42 - render_old_tcp_file (Timeout)
	 43 - render_old_config_tcp_file (Timeout)
	 44 - render_old_config_timestamp_tcp_file (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
