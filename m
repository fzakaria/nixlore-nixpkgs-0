From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 13.39 -> 13.52
Date: Mon, 16 Feb 2026 04:22:20 +0000
Message-ID: <490807.c3906355266@nixpkgs.nixlore.dev>
In-Reply-To: <490807@nixpkgs.nixlore.dev>
References: <490807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490807#issuecomment-3906355266
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490807`
Commit: [`d947b799660285e1714509f1fd0f95e81461d077`](https://github.com/NixOS/nixpkgs/commit/d947b799660285e1714509f1fd0f95e81461d077) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d947b799660285e1714509f1fd0f95e81461d077..pull/490807/head))
Merge: [`8e94bc63230545140bfcaf814eb53f9c9e97f991`](https://github.com/NixOS/nixpkgs/commit/8e94bc63230545140bfcaf814eb53f9c9e97f991)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22044721898

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- fastcap
- fastcap.doc
- nuweb

  :white_check_mark: 91 packages built:

- advi
- ansel
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- gotenberg
- gotenberg.hyphen
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ne
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentx
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- python314Packages.recoll
- qmk
- qmk.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- ravedude
- recoll-nox
- shutter
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- tinygo
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec
- zettlr

---

Error logs: `x86_64-linux`

fastcap
<pre>  144 |          exit(0);                                                           \
      |          ^~~~
mulSetup.c:1031:17: note: in expansion of macro &#x27;CALLOC&#x27;
 1031 |   if(vects &gt; 0) CALLOC(child-&gt;interList, vects, cube*, ON, AMSC);
      |                 ^~~~~~
mulSetup.c: At top level:
mulSetup.c:1040:8: warning: return type defaults to &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
 1040 | static getAllInter(sys)
      |        ^~~~~~~~~~~
mulSetup.c: In function &#x27;getAllInter&#x27;:
mulSetup.c:1040:8: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
mulSetup.c: At top level:
mulSetup.c:1062:8: warning: return type defaults to &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
 1062 | static set_vector_masks(sys)
      |        ^~~~~~~~~~~~~~~~
mulSetup.c: In function &#x27;set_vector_masks&#x27;:
mulSetup.c:1062:8: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
make[1]: *** [&lt;builtin&gt;: mulSetup.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:28: fastcap] Error 2</pre>

nuweb
<pre>      |             ^~~~~~~~~~
main.c:198:15: error: too many arguments to function &#x27;collect_numbers&#x27;; expected 0, have 1
  198 |               collect_numbers(aux_name);
      |               ^~~~~~~~~~~~~~~ ~~~~~~~~
global.h:126:13: note: declared here
  126 | extern void collect_numbers();
      |             ^~~~~~~~~~~~~~~
main.c:199:15: error: too many arguments to function &#x27;write_tex&#x27;; expected 0, have 2
  199 |               write_tex(source_name, tex_name);
      |               ^~~~~~~~~ ~~~~~~~~~~~
global.h:107:13: note: declared here
  107 | extern void write_tex();
      |             ^~~~~~~~~
main.c:203:13: error: too many arguments to function &#x27;write_files&#x27;; expected 0, have 1
  203 |             write_files(file_names);
      |             ^~~~~~~~~~~ ~~~~~~~~~~
global.h:112:13: note: declared here
  112 | extern void write_files();
      |             ^~~~~~~~~~~
make: *** [&lt;builtin&gt;: main.o] Error 1</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- fastcap
- fastcap.doc
- nuweb

  :white_check_mark: 86 packages built:

- advi
- ansel
- apostrophe
- art
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- digikam
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
- gotenberg
- gotenberg.hyphen
- hugin
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- immich
- klipper-firmware
- klipper-flash
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- megapixels
- metadata-cleaner
- ne
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- opentx
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- python314Packages.recoll
- qmk
- qmk.dist
- rapid-photo-downloader
- rapid-photo-downloader.dist
- ravedude
- recoll-nox
- shutter
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- tinygo
- yosys-bluespec

---

Error logs: `aarch64-linux`

fastcap
<pre>  144 |          exit(0);                                                           \
      |          ^~~~
mulSetup.c:1031:17: note: in expansion of macro &#x27;CALLOC&#x27;
 1031 |   if(vects &gt; 0) CALLOC(child-&gt;interList, vects, cube*, ON, AMSC);
      |                 ^~~~~~
mulSetup.c: At top level:
mulSetup.c:1040:8: warning: return type defaults to &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
 1040 | static getAllInter(sys)
      |        ^~~~~~~~~~~
mulSetup.c: In function &#x27;getAllInter&#x27;:
mulSetup.c:1040:8: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
mulSetup.c: At top level:
mulSetup.c:1062:8: warning: return type defaults to &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-int-Wimplicit-int8;;]
 1062 | static set_vector_masks(sys)
      |        ^~~~~~~~~~~~~~~~
mulSetup.c: In function &#x27;set_vector_masks&#x27;:
mulSetup.c:1062:8: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
make[1]: *** [&lt;builtin&gt;: mulSetup.o] Error 1
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:28: fastcap] Error 2</pre>

nuweb
<pre>      |             ^~~~~~~~~~
main.c:198:15: error: too many arguments to function &#x27;collect_numbers&#x27;; expected 0, have 1
  198 |               collect_numbers(aux_name);
      |               ^~~~~~~~~~~~~~~ ~~~~~~~~
global.h:126:13: note: declared here
  126 | extern void collect_numbers();
      |             ^~~~~~~~~~~~~~~
main.c:199:15: error: too many arguments to function &#x27;write_tex&#x27;; expected 0, have 2
  199 |               write_tex(source_name, tex_name);
      |               ^~~~~~~~~ ~~~~~~~~~~~
global.h:107:13: note: declared here
  107 | extern void write_tex();
      |             ^~~~~~~~~
main.c:203:13: error: too many arguments to function &#x27;write_files&#x27;; expected 0, have 1
  203 |             write_files(file_names);
      |             ^~~~~~~~~~~ ~~~~~~~~~~
global.h:112:13: note: declared here
  112 | extern void write_files();
      |             ^~~~~~~~~~~
make: *** [&lt;builtin&gt;: main.o] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- recoll (python313Packages.recoll)
- python314Packages.recoll
- recoll-nox
- superfile

  :white_check_mark: 53 packages built:

- advi
- blahtexml
- blahtexml.doc
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fzf-preview
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- plakativ
- plakativ.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker

---

Error logs: `x86_64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/hxzn7zygy0lxw4s89i86wsa5k0nhwjwk-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-38358-8312735/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/hxzn7zygy0lxw4s89i86wsa5k0nhwjwk-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-38358-8312733/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[100/132] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[101/132] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[102/132] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[103/132] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[104/132] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[105/132] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[106/132] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[107/132] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[108/132] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[109/132] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/6b76b9a16vi0sz0410mcsc5bxnqjyc1y-xapian-1.4.27/lib/libxapian.dylib /nix/store/1jjbhma370vyaz3kl31k4qiz37l3az6b-libxml2-2.15.1/lib/libxml2.dylib /nix/store/4q7qr9bvjl4ykj5yayz0y2as2802wvmw-libxslt-1.1.45/lib/libxslt.dylib /nix/store/x76b36x85dy7q9bqnj5m5i1dzqsrahl9-zlib-1.3.1/lib/libz.dylib /nix/store/vw105dy8dn9axgfnhdk06122ycavxv4y-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/0b11sl1s441yhz6fxa6h8nr8h05c8w7p-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture x86_64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>

superfile
<pre>        tokenize_test.go:187:
            	Error Trace:	/nix/build/nix-38358-8312738/source/src/internal/ui/prompt/tokenize_test.go:187
            	Error:      	Not equal:
            	            	expected: &quot;abc\n&quot;
            	            	actual  : &quot;&quot;

            	            	Diff:
            	            	--- Expected
            	            	+++ Actual
            	            	@@ -1,2 +1 @@
            	            	-abc

            	Test:       	Test_resolveShellSubstitution/Command_with_internal_substitution
        tokenize_test.go:189:
            	Error Trace:	/nix/build/nix-38358-8312738/source/src/internal/ui/prompt/tokenize_test.go:189
            	Error:      	Should be true
            	Test:       	Test_resolveShellSubstitution/Command_with_internal_substitution
FAIL
FAIL	github.com/yorukot/superfile/src/internal/ui/prompt	2.718s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- recoll (python313Packages.recoll)
- python314Packages.recoll
- recoll-nox

  :white_check_mark: 57 packages built:

- advi
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fzf-preview
- img2pdf (python313Packages.img2pdf)
- img2pdf.dist (python313Packages.img2pdf.dist)
- manga-cli
- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- plakativ
- plakativ.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.pyexiftool
- python314Packages.pyexiftool.dist
- styx
- styx.lib
- styx.themes
- superfile
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- timelapse-deflicker
- yosys-bluespec

---

Error logs: `aarch64-darwin`

recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/h1zybrn86ifpb32xslaaf611h06d3vrn-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-6387-3474707173/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/h1zybrn86ifpb32xslaaf611h06d3vrn-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.1
Run-time dependency libxslt found: YES 1.1.45
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-6387-3474707172/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[100/132] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[101/132] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[102/132] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[103/132] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[104/132] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[105/132] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[106/132] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[107/132] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[108/132] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[109/132] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/r89jargx730mps358r88axz2zn4y8r9z-xapian-1.4.27/lib/libxapian.dylib /nix/store/xawkykvib1nndn83897hpqch02n087gg-libxml2-2.15.1/lib/libxml2.dylib /nix/store/j07rsirh33mbpf5qb7476h1dbs0rlcjg-libxslt-1.1.45/lib/libxslt.dylib /nix/store/9jnd22sbzignbmfcq5piwwd6l6xblqff-zlib-1.3.1/lib/libz.dylib /nix/store/6zysjbixkd5g1r83qpin7m7lwq4581jx-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture arm64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
