From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprutil: 1.6.3 -> 1.6.5
Date: Sat, 08 Aug 2026 05:36:06 +0000
Message-ID: <550317.c5224754852@nixpkgs.nixlore.dev>
In-Reply-To: <550317@nixpkgs.nixlore.dev>
References: <550317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550317#issuecomment-5224754852
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550317`
Commit: `c1d223a4c64a3e6b2a38e8eae429a9c240bb5ffd`

---
### `x86_64-linux`

All five failures below were reproduced with the same errors on the unmodified base commit (`2039b96f5509b05c2320be68afa0439233b786d0`) and are therefore unrelated to this PR.

  :x: 5 packages failed to build:

- kdePackages.kdev-python
- python313Packages.pysvn
- python313Packages.rbtools
- python314Packages.pysvn
- python314Packages.rbtools

  :white_check_mark: 97 packages built:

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
- davinci-resolve-studio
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
- tests.config-nix-unit
- thcrap-steam-proton-wrapper
- themechanger
- vcs2l
- weblate
- wp4nix
- ydiff

---

kdePackages.kdev-python
<pre>-- Looking for __GLIBC__
-- Looking for __GLIBC__ - found
-- Performing Test _OFFT_IS_64BIT
-- Performing Test _OFFT_IS_64BIT - Success
-- Performing Test HAVE_DATE_TIME
-- Performing Test HAVE_DATE_TIME - Success
CMake Error at /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find Python3: Found unsuitable version &quot;3.14.6&quot;, required range
  is &quot;3.4.3...&lt;3.14&quot; (found
  /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14,
  found components: Interpreter Development Development.Module
  Development.Embed)
Call Stack (most recent call first):
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindPackageHandleStandardArgs.cmake:652 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindPython/Support.cmake:4331 (find_package_handle_standard_args)
  /nix/store/jfdn7bk2k40afmmaqv85b8v043jrigm5-cmake-4.3.4/share/cmake-4.3/Modules/FindPython3.cmake:671 (include)
  CMakeLists.txt:45 (find_package)

-- Configuring incomplete, errors occurred!</pre>
