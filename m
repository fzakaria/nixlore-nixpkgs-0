From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wv2: fix build with cmake4
Date: Sat, 25 Oct 2025 12:47:01 +0000
Message-ID: <455520.c3446664281@nixpkgs.nixlore.dev>
In-Reply-To: <455520@nixpkgs.nixlore.dev>
References: <455520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455520#issuecomment-3446664281
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers Any suggestions regarding this error? 
```
-- Found LIBGSF: /nix/store/0v5lay2snl1y1l95iyahqws5am6ym013-libgsf-1.14.53/lib/libgsf-1.dylib
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST - Failed
-- Found Iconv: /nix/store/f6dybgh0x0kcp1g7vp426vb495c7mwa8-libiconv-109/lib/libiconv.dylib
-- Found ZLIB: /nix/store/jyq4rjvwky8v61zi1s8j3ibzhgizccfr-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Looking for sys/iconv.h
-- Looking for sys/iconv.h - not found
-- wv2 depends on a modern iconv installation, supporting UNICODELITTLE and
-- UNICODEBIG. The detected iconv version doesn't support these conversions.
-- 
-- Please get a new libiconv from http://www.gnu.org/software/libiconv/
-- You might want to install the library to some alternative directory, in
-- order not to overwrite your current installation. Please use the options
-- -DICONV_INCLUDE_DIR=DIR and -DICONV_LIBRARIES=DIR to specify the location.
-- 
CMake Error at CMakeLists.txt:73 (MESSAGE):
  * * * No iconv support - unable to continue.  * * *

-- Configuring incomplete, errors occurred!
```
