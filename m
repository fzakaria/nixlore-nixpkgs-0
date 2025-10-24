From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.ImageExifTool: 13.25 -> 13.39
Date: Fri, 24 Oct 2025 16:23:43 +0000
Message-ID: <455075.c3443978365@nixpkgs.nixlore.dev>
In-Reply-To: <455075@nixpkgs.nixlore.dev>
References: <455075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455075#issuecomment-3443978365
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455075`
Commit: [`b58cb912e388f596db97536b8acf17b1747a0110`](https://github.com/NixOS/nixpkgs/commit/b58cb912e388f596db97536b8acf17b1747a0110) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b58cb912e388f596db97536b8acf17b1747a0110..pull/455075/head))
Merge: [`5bdbc0717fb4d92ad6ede8ca08070a64fb589459`](https://github.com/NixOS/nixpkgs/commit/5bdbc0717fb4d92ad6ede8ca08070a64fb589459)

Logs: https://github.com/PhiliPdB/nixpkgs-review-gha/actions/runs/18776020276

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- opentx
- python312Packages.mat2
- python312Packages.mat2.dist
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc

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
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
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
- megapixels
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python312Packages.recoll
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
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
- zettlr

---

Error logs: `x86_64-linux`

mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 133.57s (0:02:13) ============</pre>

opentx
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:15 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

python312Packages.mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 111.07s (0:01:51) ============</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- mat2 (python313Packages.mat2)
- mat2.dist (python313Packages.mat2.dist)
- metadata-cleaner
- opentx
- python312Packages.mat2
- python312Packages.mat2.dist

  :white_check_mark: 85 packages built:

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
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fastcap
- fastcap.doc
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
- megapixels
- ne
- nuweb
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfarranger
- pdfarranger.dist
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- phockup
- photofield
- photoprism
- pict-rs
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python312Packages.recoll
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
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

mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 84.07s (0:01:24) =============</pre>

opentx
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:15 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

python312Packages.mat2
<pre>FAILED tests/test_libmat2.py::TestGetMeta::test_png - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_svg - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tar - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_tiff - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wav - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_wmv - ValueError
FAILED tests/test_libmat2.py::TestGetMeta::test_zip - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_all_parametred - ValueError
FAILED tests/test_libmat2.py::TestCleaning::test_epub - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tar - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarbz2 - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_targz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_tarxz - ValueError
FAILED tests/test_libmat2.py::TestCleaningArchives::test_zip - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_avi_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestNoSandbox::test_png_nosandbox - ValueError
FAILED tests/test_libmat2.py::TestComplexOfficeFiles::test_complex_pptx - AssertionError: False is not true
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - ValueError
FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_exiftool_overwrite - AssertionError: False is not true
============ 50 failed, 75 passed, 12 warnings in 68.67s (0:01:08) =============</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- paperless-ngx
- paperless-ngx.dist
- python312Packages.recoll
- recoll (python313Packages.recoll)
- recoll-nox

  :white_check_mark: 57 packages built:

- advi
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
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
- pdfarranger
- pdfarranger.dist
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- phockup
- photofield
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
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

Error logs: `x86_64-darwin`

python312Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/d0bhmxx6l76j3j5p1dxdv3rvx5f5w9ys-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.0
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-6455-2443703376/recoll-1.43.5/build/meson-logs/meson-log.txt</pre>

recoll
<pre>C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/d0bhmxx6l76j3j5p1dxdv3rvx5f5w9ys-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.0
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-6455-2443703377/recoll-1.43.5/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[99/131] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[100/131] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[101/131] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[102/131] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[103/131] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[104/131] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[105/131] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[106/131] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[107/131] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[108/131] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/ydr4q6h6ghw0fd77f6vj403fy401kpb6-xapian-1.4.27/lib/libxapian.dylib /nix/store/kbpfj4k2zwvwn98vjk7vk66wkam45ls1-libxml2-2.15.0/lib/libxml2.dylib /nix/store/aacf4vws5yhf2ms2cbaqfk5yiccja724-libxslt-1.1.43/lib/libxslt.dylib /nix/store/yjxlzincrhac0fvc5dy2j0nbg0lqhqhp-zlib-1.3.1/lib/libz.dylib /nix/store/i5vcpdxxqdqjhq4bikyfmbzwvnawwyn4-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/4mn3pvf8ahm21qjdh4r2w1lf90gcv9yq-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture x86_64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- paperless-ngx
- paperless-ngx.dist
- python312Packages.recoll
- recoll (python313Packages.recoll)
- recoll-nox

  :white_check_mark: 57 packages built:

- advi
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- exiftool (perl540Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl540Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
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
- pdfarranger
- pdfarranger.dist
- perl538Packages.ImageExifTool
- perl538Packages.ImageExifTool.devdoc
- phockup
- photofield
- plakativ
- plakativ.dist
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.mat2
- python312Packages.mat2.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- python312Packages.pyexiftool
- python312Packages.pyexiftool.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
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

python312Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/niz4jpjf9x38ja6i74mzx14vdnscf9va-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.0
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-7097-2806594162/recoll-1.43.5/build/meson-logs/meson-log.txt</pre>

recoll
<pre>C compiler for the host machine: clang (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.2 &quot;clang version 21.1.2&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/niz4jpjf9x38ja6i74mzx14vdnscf9va-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libxml-2.0 found: YES 2.15.0
Run-time dependency libxslt found: YES 1.1.43
Run-time dependency zlib found: YES 1.3.1
Run-time dependency libmagic found: YES 5.45
Run-time dependency xapian-core found: YES 1.4.27
Run-time dependency threads found: YES
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency x11 found: NO (tried pkgconfig and framework)

meson.build:79:25: ERROR: Dependency &quot;x11&quot; not found, tried pkgconfig and framework

A full log can be found at /nix/build/nix-7097-2806594164/recoll-1.43.5/build/meson-logs/meson-log.txt</pre>

recoll-nox
<pre>[99/131] Compiling C++ object librecoll.39.dylib.p/utils_readfile.cpp.o
[100/131] Compiling C++ object librecoll.39.dylib.p/utils_smallut.cpp.o
[101/131] Compiling C++ object librecoll.39.dylib.p/utils_strmatcher.cpp.o
[102/131] Compiling C++ object librecoll.39.dylib.p/utils_transcode.cpp.o
[103/131] Compiling C++ object librecoll.39.dylib.p/utils_utf8iter.cpp.o
[104/131] Compiling C++ object librecoll.39.dylib.p/utils_wipedir.cpp.o
[105/131] Compiling C++ object librecoll.39.dylib.p/utils_x11mon.cpp.o
[106/131] Compiling C++ object librecoll.39.dylib.p/utils_zlibut.cpp.o
[107/131] Compiling C++ object librecoll.39.dylib.p/internfile_finderxattr.cpp.o
[108/131] Linking target librecoll.39.dylib
FAILED: [code=1] librecoll.39.dylib
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/ywb4ljbsc0vwgx2525j1ldq5jhdn82gf-xapian-1.4.27/lib/libxapian.dylib /nix/store/zagpyzlnvy5szr4sd1flad6njzfn6swi-libxml2-2.15.0/lib/libxml2.dylib /nix/store/4mas6gar107vkqljkf6wxi9c2xnj7qlb-libxslt-1.1.43/lib/libxslt.dylib /nix/store/jyq4rjvwky8v61zi1s8j3ibzhgizccfr-zlib-1.3.1/lib/libz.dylib /nix/store/yl9hrmqqp1qn4xj8ysha5vmv3hyyyqjy-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/ybygcq3s191f07bwgxbqpgqv0ak4h17k-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture arm64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
