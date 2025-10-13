From: "thor" <thor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyPackages_3_3.nokogiri
Date: Mon, 13 Oct 2025 08:45:57 +0000
Message-ID: <449970.c3396461869@nixpkgs.nixlore.dev>
In-Reply-To: <449970@nixpkgs.nixlore.dev>
References: <449970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449970#issuecomment-3396461869
X-GitHub-Login: thor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Disregard, I can't read what Wolfgang just wrote above.

~~Building on darwin from `master`:~~
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
this derivation will be built:
  /nix/store/99c2vsksflj27a4yis12f8p84vi3xxap-ruby3.3-nokogiri-1.18.10.drv
building '/nix/store/99c2vsksflj27a4yis12f8p84vi3xxap-ruby3.3-nokogiri-1.18.10.drv'...
ruby3.3-nokogiri> Running phase: unpackPhase
ruby3.3-nokogiri> Running phase: patchPhase
ruby3.3-nokogiri> Running phase: updateAutotoolsGnuConfigScriptsPhase
ruby3.3-nokogiri> Running phase: configurePhase
ruby3.3-nokogiri> no configure script, doing nothing
ruby3.3-nokogiri> Running phase: installPhase
ruby3.3-nokogiri> buildFlags: --use-system-libraries --with-zlib-lib=/nix/store/5vnba43n1w87cs2i2dd242zy88k4dwf9-zlib-1.3.1/lib --with-zlib-include=/nix/store/86xjpgsysygxdhfczssrlj24mi22wxiq-zlib-1.3.1-dev/include --with-xml2-lib=/nix/store/qza77nhj589j19ppmslplgv7x48faqid-libxml2-2.14.6/lib --with-xml2-include=/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 --with-xslt-lib=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-xslt-include=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-exslt-lib=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-exslt-include=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-iconv-dir=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109 --with-opt-include=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109/include
ruby3.3-nokogiri> WARNING:  You build with buildroot.
ruby3.3-nokogiri>   Build root: /
ruby3.3-nokogiri>   Bin dir: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/bin
ruby3.3-nokogiri>   Gem home: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0
ruby3.3-nokogiri>   Plugins dir: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/plugins
ruby3.3-nokogiri> Building native extensions with: '--use-system-libraries --with-zlib-lib=/nix/store/5vnba43n1w87cs2i2dd242zy88k4dwf9-zlib-1.3.1/lib --with-zlib-include=/nix/store/86xjpgsysygxdhfczssrlj24mi22wxiq-zlib-1.3.1-dev/include --with-xml2-lib=/nix/store/qza77nhj589j19ppmslplgv7x48faqid-libxml2-2.14.6/lib --with-xml2-include=/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 --with-xslt-lib=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-xslt-include=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-exslt-lib=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-exslt-include=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-iconv-dir=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109 --with-opt-include=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109/include'
ruby3.3-nokogiri> This could take a while...
ruby3.3-nokogiri> ERROR:  Error installing /nix/store/nfyv13da1dm39karig906xb4j5rmcv31-nokogiri-1.18.10.gem:
ruby3.3-nokogiri>       ERROR: Failed to build gem native extension.
ruby3.3-nokogiri> 
ruby3.3-nokogiri>     current directory: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10/ext/nokogiri
ruby3.3-nokogiri> /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/bin/ruby extconf.rb --use-system-libraries --with-zlib-lib\=/nix/store/5vnba43n1w87cs2i2dd242zy88k4dwf9-zlib-1.3.1/lib --with-zlib-include\=/nix/store/86xjpgsysygxdhfczssrlj24mi22wxiq-zlib-1.3.1-dev/include --with-xml2-lib\=/nix/store/qza77nhj589j19ppmslplgv7x48faqid-libxml2-2.14.6/lib --with-xml2-include\=/nix/store/3ydndym6ivg31py7l4flz3lpc28ww15l-libxml2-2.14.6-dev/include/libxml2 --with-xslt-lib\=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-xslt-include\=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-exslt-lib\=/nix/store/bwr6i3fgidd0r171h620k1ivp2g74c9j-libxslt-1.1.43/lib --with-exslt-include\=/nix/store/p80briilkygcsyrph9lwkaf9mxyaadnc-libxslt-1.1.43-dev/include --with-iconv-dir\=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109 --with-opt-include\=/nix/store/2ilm1l0xy457r1py73n1sxh2c8pc1sq1-libiconv-109/include
ruby3.3-nokogiri> checking for whether -std=c99 is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Wno-declaration-after-statement is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -O2 is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -g is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Winline is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Wmissing-noreturn is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Wconversion is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Wno-error=unused-command-line-argument-hard-error-in-future is accepted as CFLAGS... no
ruby3.3-nokogiri> checking for whether -Wno-unknown-warning-option is accepted as CFLAGS... no
ruby3.3-nokogiri> Building nokogiri using system libraries.
ruby3.3-nokogiri> checking for gzdopen() in -lz... yes
ruby3.3-nokogiri> checking for xmlParseDoc() in -lxml2... yes
ruby3.3-nokogiri> checking for xsltParseStylesheetDoc() in -lxslt... yes
ruby3.3-nokogiri> checking for exsltFuncRegister() in -lexslt... yes
ruby3.3-nokogiri> Using mini_portile version 2.8.9
ruby3.3-nokogiri> ---------- IMPORTANT NOTICE ----------
ruby3.3-nokogiri> Building Nokogiri with a packaged version of libgumbo-1.0.0-nokogiri.
ruby3.3-nokogiri> Configuration options: --enable-shared --disable-static
ruby3.3-nokogiri> Copying gumbo-parser files into tmp/arm64-apple-darwin24/ports/libgumbo/1.0.0-nokogiri/gumbo-parser...
ruby3.3-nokogiri> Running 'compile' for libgumbo 1.0.0-nokogiri... OK
ruby3.3-nokogiri> Activating libgumbo 1.0.0-nokogiri (from ports/arm64-darwin24/libgumbo/1.0.0-nokogiri)...
ruby3.3-nokogiri> checking for whether -I/nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10/ext/nokogiri/ports/arm64-darwin24/libgumbo/1.0.0-nokogiri/include is accepted as CPPFLAGS... no
ruby3.3-nokogiri> checking for gumbo_parse_with_options() in nokogiri_gumbo.h... yes
ruby3.3-nokogiri> checking for xmlCtxtSetOptions()... yes
ruby3.3-nokogiri> checking for xmlCtxtGetOptions()... yes
ruby3.3-nokogiri> checking for xmlSwitchEncodingName()... yes
ruby3.3-nokogiri> checking for rb_category_warning()... yes
ruby3.3-nokogiri> checking for whether -DNOKOGIRI_OTHER_LIBRARY_VERSIONS="\"libgumbo:1.0.0-nokogiri\"" is accepted as CPPFLAGS... no
ruby3.3-nokogiri> creating Makefile
ruby3.3-nokogiri> 
ruby3.3-nokogiri> current directory: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10/ext/nokogiri
ruby3.3-nokogiri> make DESTDIR\= sitearchdir\=./.gem.20251013-3568-y5fdv8 sitelibdir\=./.gem.20251013-3568-y5fdv8 clean
ruby3.3-nokogiri> 
ruby3.3-nokogiri> current directory: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10/ext/nokogiri
ruby3.3-nokogiri> make DESTDIR\= sitearchdir\=./.gem.20251013-3568-y5fdv8 sitelibdir\=./.gem.20251013-3568-y5fdv8
ruby3.3-nokogiri> compiling gumbo.c
ruby3.3-nokogiri> In file included from gumbo.c:30:
ruby3.3-nokogiri> In file included from ./nokogiri.h:81:
ruby3.3-nokogiri> In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby.h:38:
ruby3.3-nokogiri> In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/ruby.h:28:
ruby3.3-nokogiri> In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic.h:24:
ruby3.3-nokogiri> In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic/char.h:29:
ruby3.3-nokogiri> /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rstring.h:398:24: warning: default initialization of an object of type 'struct RString' with const member leaves the object uninitialized [-Wdefault-const-init-field-unsafe]
ruby3.3-nokogiri>   398 |         struct RString retval;
ruby3.3-nokogiri>       |                        ^
ruby3.3-nokogiri> /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rbasic.h:88:17: note: member 'klass' declared 'const' here
ruby3.3-nokogiri>    88 |     const VALUE klass;
ruby3.3-nokogiri>       |                 ^
ruby3.3-nokogiri> gumbo.c:32:10: fatal error: 'nokogiri_gumbo.h' file not found
ruby3.3-nokogiri>    32 | #include "nokogiri_gumbo.h"
ruby3.3-nokogiri>       |          ^~~~~~~~~~~~~~~~~~
ruby3.3-nokogiri> 1 warning and 1 error generated.
ruby3.3-nokogiri> make: *** [Makefile:248: gumbo.o] Error 1
ruby3.3-nokogiri> 
ruby3.3-nokogiri> make failed, exit code 2
ruby3.3-nokogiri> 
ruby3.3-nokogiri> Gem files will remain installed in /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10 for inspection.
ruby3.3-nokogiri> Results logged to /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/extensions/arm64-darwin-24/3.3.0/nokogiri-1.18.10/gem_make.out
error: builder for '/nix/store/99c2vsksflj27a4yis12f8p84vi3xxap-ruby3.3-nokogiri-1.18.10.drv' failed with exit code 1;
       last 25 log lines:
       > current directory: /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10/ext/nokogiri
       > make DESTDIR\= sitearchdir\=./.gem.20251013-3568-y5fdv8 sitelibdir\=./.gem.20251013-3568-y5fdv8
       > compiling gumbo.c
       > In file included from gumbo.c:30:
       > In file included from ./nokogiri.h:81:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby.h:38:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/ruby.h:28:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic.h:24:
       > In file included from /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/arithmetic/char.h:29:
       > /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rstring.h:398:24: warning: default initialization of an object of type 'struct RString' with const member leaves the object uninitialized [-Wdefault-const-init-field-unsafe]
       >   398 |         struct RString retval;
       >       |                        ^
       > /nix/store/5kmiw2wqmhk6y0ij77z6xpw3jddbqmii-ruby-3.3.9/include/ruby-3.3.0/ruby/internal/core/rbasic.h:88:17: note: member 'klass' declared 'const' here
       >    88 |     const VALUE klass;
       >       |                 ^
       > gumbo.c:32:10: fatal error: 'nokogiri_gumbo.h' file not found
       >    32 | #include "nokogiri_gumbo.h"
       >       |          ^~~~~~~~~~~~~~~~~~
       > 1 warning and 1 error generated.
       > make: *** [Makefile:248: gumbo.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/gems/nokogiri-1.18.10 for inspection.
       > Results logged to /nix/store/01hjzfnif9vmmhia5q0rl8sywqkq2ihn-ruby3.3-nokogiri-1.18.10/lib/ruby/gems/3.3.0/extensions/arm64-darwin-24/3.3.0/nokogiri-1.18.10/gem_make.out
       For full logs, run:
         nix log /nix/store/99c2vsksflj27a4yis12f8p84vi3xxap-ruby3.3-nokogiri-1.18.10.drv
```
