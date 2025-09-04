From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.28.5 -> 0.28.7
Date: Thu, 04 Sep 2025 06:47:47 +0000
Message-ID: <438993.c3252170708@nixpkgs.nixlore.dev>
In-Reply-To: <438993@nixpkgs.nixlore.dev>
References: <438993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438993#issuecomment-3252170708
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438993`
Commit: `0960d502488e1f988a5641e455ce5390fae4cba7`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- libsForQt5.kfilemetadata
- merkaartor
- nomacs
- plasma5Packages.kfilemetadata

  :x: 3 packages failed to build:

- mediagoblin
- mediagoblin.dist
- pdf2djvu

  :white_check_mark: 48 packages built:

- bulk_extractor
- darktable
- exiv2
- exiv2.dev
- exiv2.doc
- exiv2.lib
- exiv2.man
- gegl
- gegl.dev
- gegl.devdoc
- gexiv2
- gexiv2.dev
- gexiv2.devdoc
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.resynthesizer
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnunet
- gnunet-messenger-cli
- gpscorrelate
- gramps
- gramps.dist
- libextractor
- libgnunetchat
- photini
- photini.dist
- photoqt
- previewqt
- python312Packages.exiv2
- python312Packages.exiv2.dist
- python312Packages.py3exiv2
- python312Packages.py3exiv2.dist
- python313Packages.exiv2
- python313Packages.exiv2.dist
- python313Packages.py3exiv2
- python313Packages.py3exiv2.dist
- viking
- vimiv-qt
- vimiv-qt.dist

---

Error logs: `aarch64-darwin`

pdf2djvu
<pre>$ cp /nix/store/wc59y0l79jqw5yvyn94xvl9mzvcpw16r-libtool-2.5.4/share/libtool/build-aux/config.guess tools/
$ rm -f tools/config.rpath
$ for gettext_dir in /usr/local/share/gettext /nix/store/8kzqz379ffbx14kd8ipr9s5s14ldih1r-gettext-0.25.1/share/gettext
$ '[' -d /usr/local/share/gettext ']'
$ for gettext_dir in /usr/local/share/gettext /nix/store/8kzqz379ffbx14kd8ipr9s5s14ldih1r-gettext-0.25.1/share/gettext
$ '[' -d /nix/store/8kzqz379ffbx14kd8ipr9s5s14ldih1r-gettext-0.25.1/share/gettext ']'
$ break
$ cp /nix/store/8kzqz379ffbx14kd8ipr9s5s14ldih1r-gettext-0.25.1/share/gettext/config.rpath tools/
$ mkdir -p m4
$ aclocal -I m4 --install
configure.ac:186: warning: macro 'AM_GNU_GETTEXT' not found in library
configure.ac:187: warning: macro 'AM_GNU_GETTEXT_VERSION' not found in library
configure.ac:188: warning: macro 'AM_ICONV' not found in library
aclocal: installing 'm4/pkg.m4' from '/nix/store/4x6xfzg9dw82nk91v9i5rcv5shqrhaqj-pkg-config-wrapper-0.29.2/share/aclocal/pkg.m4'
$ autoconf
configure.ac:186: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:187: error: possibly undefined macro: AM_GNU_GETTEXT_VERSION
configure.ac:188: error: possibly undefined macro: AM_ICONV</pre>
