From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: fix build of vendored freeglut with gcc15
Date: Wed, 03 Dec 2025 00:27:01 +0000
Message-ID: <467317.c3604500814@nixpkgs.nixlore.dev>
In-Reply-To: <467317@nixpkgs.nixlore.dev>
References: <467317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467317#issuecomment-3604500814
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467317`
Commit: `d933df8d01ddf3c6fdccd17039ec105fcfbd176d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- llpp

  :white_check_mark: 106 packages built:

- apvlv
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- beamerpresenter (beamerpresenter-mupdf)
- browsr
- browsr.dist
- cardimpose (python313Packages.cardimpose)
- cardimpose.dist (python313Packages.cardimpose.dist)
- cat9-wrapped
- cups-browsed
- cups-filters
- durden-wrapped
- foomatic-db
- foomatic-db-ppds
- foomatic-db-ppds-withNonfreeDb
- gcs
- kcc
- kcc.dist
- libcupsfilters
- libppd
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- librum
- lue
- lue.dist
- manga-cli
- mcomix
- mcomix.dist
- mupdf
- mupdf.bin
- mupdf.dev
- mupdf.doc
- mupdf.man
- newelle
- ocsinventory-agent
- ocsinventory-agent.devdoc
- perl538Packages.NetCUPS
- perl538Packages.NetCUPS.devdoc
- perlPackages.NetCUPS (perl540Packages.NetCUPS)
- perlPackages.NetCUPS.devdoc (perl540Packages.NetCUPS.devdoc)
- pipeworld-wrapped
- plakativ
- plakativ.dist
- prio-wrapped
- ptouch-driver
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.cardimpose
- python312Packages.cardimpose.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.llm-pdf-to-images
- python312Packages.llm-pdf-to-images.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pdf2docx
- python312Packages.pdf2docx.dist
- python312Packages.pymupdf
- python312Packages.pymupdf.dist
- python312Packages.pymupdf4llm
- python312Packages.pymupdf4llm.dist
- python312Packages.pytikz-allefeld
- python312Packages.pytikz-allefeld.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.llm-pdf-to-images
- python313Packages.llm-pdf-to-images.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pdf2docx
- python313Packages.pdf2docx.dist
- python313Packages.pymupdf
- python313Packages.pymupdf.dist
- python313Packages.pymupdf4llm
- python313Packages.pymupdf4llm.dist
- python313Packages.pytikz-allefeld
- python313Packages.pytikz-allefeld.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- sioyek
- splix
- system-config-printer
- termpdfpy
- termpdfpy.dist
- texpresso
- xarcan
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_pdf_mupdf

---

Error logs: `x86_64-linux`

llpp
<pre>./link.c:2563:5: error: implicit declaration of function &#x27;pdf_get_embedded_file_params&#x27;; did you mean &#x27;pdf_add_embedded_file&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 2563 |     pdf_get_embedded_file_params (state.ctx, fs, &amp;file_params);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |     pdf_add_embedded_file
./link.c:2564:42: error: request for member &#x27;filename&#x27; in something not a structure or union
 2564 |     ret_v = caml_copy_string (file_params.filename);
      |                                          ^
In file included from ./link.c:38:
./link.c: In function &#x27;ml_savefileannot&#x27;:
/nix/store/ypzb47w33xpc56j91qxam2bahs3198w9-ocaml-5.3.0/lib/ocaml/caml/memory.h:278:29: warning: unused variable &#x27;caml__frame&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
  278 |   struct caml__roots_block *caml__frame = *caml_local_roots_ptr
      |                             ^~~~~~~~~~~
/nix/store/ypzb47w33xpc56j91qxam2bahs3198w9-ocaml-5.3.0/lib/ocaml/caml/memory.h:289:3: note: in expansion of macro &#x27;CAMLparam0&#x27;
  289 |   CAMLparam0 (); \
      |   ^~~~~~~~~~
./link.c:2572:5: note: in expansion of macro &#x27;CAMLparam3&#x27;
 2572 |     CAMLparam3 (ptr_v, n_v, path_v);
      |     ^~~~~~~~~~
ocamlc -ccopt &quot;-g -std=c11 -I/nix/store/sbhg4bnrg0l22936dbwrnl33vzd3kcmf-libx11-1.8.12-dev/include -I/nix/store/l7mab2s2kjsz2pz8dfgvh39af7w7gji1-xorgproto-2024.1/include -I/nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -I/nix/store/hqvsiah013yzb17b13fn18fpqk7m13cg-zlib-1.3.1-dev/include -I/nix/store/xnmcy5yqxhv18hvhkhnrraijanxmyzg5-gumbo-0.13.2/include -I/nix/store/in8r38zqb52a9x83avwxw098g7h4f88x-openjpeg-2.5.4-dev/include/openjpeg-2.5 -I/nix/store/978afdy60i94ffw14rxsmpxr552v8xry-libjpeg-turbo-3.1.2-dev/include -I/nix/store/fyf45yywbqkfzli3k153lngkkdhk7w58-harfbuzz-12.1.0-dev/include/harfbuzz -Wall -Wextra -pedantic -O2 -D_POSIX_C_SOURCE -DGL_H=&#x27;&lt;GL/gl.h&gt;&#x27; -DTEXT_TYPE=GL_TEXTURE_RECTANGLE_ARB -MMD -MF build/link.o.dep -MT_&quot; -o build/link.o -c ./link.c failed
build failed</pre>

---

`llpp` does not build on `master`, seems unrelated
