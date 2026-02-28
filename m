From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiftool: 13.39 -> 13.52
Date: Sat, 28 Feb 2026 00:58:36 +0000
Message-ID: <490807.c3975925278@nixpkgs.nixlore.dev>
In-Reply-To: <490807@nixpkgs.nixlore.dev>
References: <490807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490807#issuecomment-3975925278
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490807`
Commit: [`fd3c362e968389c961eecfb201f98851f74d2598`](https://github.com/NixOS/nixpkgs/commit/fd3c362e968389c961eecfb201f98851f74d2598) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd3c362e968389c961eecfb201f98851f74d2598..pull/490807/head))
Merge: [`5cdc4c8137a28a2c550bf146837b2911c36a1b56`](https://github.com/NixOS/nixpkgs/commit/5cdc4c8137a28a2c550bf146837b2911c36a1b56)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22500893027

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- fastcap
- fastcap.doc
- gotenberg
- gotenberg.hyphen
- nuweb
- paperless-ngx
- paperless-ngx.dist
- python314Packages.mat2
- python314Packages.mat2.dist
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
- exiftool (perl5Packages.ImageExifTool, perlPackages.ImageExifTool)
- exiftool.devdoc (perl5Packages.ImageExifTool.devdoc, perlPackages.ImageExifTool.devdoc)
- f2
- fgallery
- fzf-preview
- gcstar
- geeqie
- go-away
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
- pdfarranger
- pdfarranger.dist
- phockup
- photofield
- photoprism
- photoview
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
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

paperless-ngx
<pre>47.17s call     src/documents/tests/test_migration_encrypted_webp_conversion.py::TestMigrateToEncrytpedWebPThumbnails::test_do_nothing_if_converted
46.96s call     src/documents/tests/test_migration_encrypted_webp_conversion.py::TestMigrateToEncrytpedWebPThumbnails::test_convert_thumbnails
46.44s call     src/documents/tests/test_migration_workflows.py::TestReverseMigrateWorkflow::test_remove_workflow_permissions_and_migrate_workflows_to_consumption_templates
45.50s call     src/documents/tests/test_migration_encrypted_webp_conversion.py::TestMigrateToEncrytpedWebPThumbnails::test_convert_mixed
33.71s call     src/documents/tests/test_migration_storage_path_template.py::TestMigrateStoragePathToTemplate::test_migrate_old_to_new_storage_path
31.11s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCountBackwards::test_remove_number_of_pages_to_page_count
30.44s call     src/documents/tests/test_migration_document_pages_count.py::TestMigrateDocumentPageCount::testDocumentPageCountMigrated
27.91s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_force
27.20s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_single_page_mixed
24.67s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error_notext
21.95s call     src/paperless_tesseract/tests/test_parser.py::TestParser::test_with_form_error
21.22s call     src/documents/tests/test_migration_custom_field_selects.py::TestMigrationCustomFieldSelectsReverse::test_migrate_new_to_old_select_fields
20.75s call     src/documents/tests/test_barcodes.py::TestAsnBarcodesZxing::test_scan_file_for_qrcode_with_upscale
19.96s call     src/documents/tests/test_migration_custom_field_selects.py::TestMigrateCustomFieldSelects::test_migrate_old_to_new_select_fields
19.09s call     src/documents/tests/test_migration_created.py::TestMigrateDocumentCreated::testDocumentCreatedMigrated
18.39s call     src/documents/tests/test_barcodes.py::TestAsnBarcode::test_scan_file_for_qrcode_with_upscale
17.07s call     src/documents/tests/test_barcodes.py::TestBarcodeZxing::test_scan_tiff_for_separating_barcodes
=========================== short test summary info ============================
SUBFAILED(f_body=&#x27;electronic&#x27;, f_from=None, f_subject=None) src/paperless_mail/tests/test_preprocessor.py::TestMail::test_filters - AssertionError: 1 != 2
1 failed, 1416 passed, 15 skipped, 67 warnings, 63 subtests passed in 2099.53s (0:34:59)</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 456.13s (0:07:36) ===================</pre>

xyce
<pre>YLIN/ylin-2port-sparam...........................................passed[sh]      (Time:   1s =   0.21cs +   0vs)
YLIN/ylin-2port-yparam-db........................................passed[sh]      (Time:   0s =   0.23cs +   0vs)
YLIN/ylin-2port-yparam-freqMult..................................passed[sh]      (Time:   1s =   0.83cs +   0vs)
YLIN/ylin-2port-yparam-ma........................................passed[sh]      (Time:   1s =   0.18cs +   0vs)
YLIN/ylin-2port-yparam-matrixFormat..............................passed[sh]      (Time:   0s =   0.62cs +   0vs)
YLIN/ylin-2port-yparam-ts1.......................................passed[sh]      (Time:   0s =   0.21cs +   0vs)
YLIN/ylin-2port-yparam...........................................passed[sh]      (Time:   0s =   0.20cs +   0vs)
YLIN/ylin-2port-zparam...........................................passed[sh]      (Time:   0s =   0.22cs +   0vs)
YLIN/ylin-5port-yparam...........................................passed[sh]      (Time:   1s =   0.43cs +   0vs)
YLIN/ISC_FD/Eiger1-1port-nonlinear...............................passed[sh]      (Time:   1s =   0.37cs +   0vs)
YLIN/ISC_FD/Eiger2-1port-linear..................................passed[sh]      (Time:   0s =   0.46cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear-ts1...........................passed[sh]      (Time:   0s =   0.41cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear...............................passed[sh]      (Time:   1s =   0.37cs +   0vs)
YLIN/ISC_FD/opAmpWithFDIsc.......................................passed[sh]      (Time:   0s =   0.13cs +   0vs)
YLIN/ISC_FD/test5................................................passed[sh]      (Time:   1s =   0.22cs +   0vs)
YLIN/ISC_TD/ErrorMessageTest.....................................passed[sh]      (Time:   0s =   0.14cs +   0vs)
YLIN/ISC_TD/opAmpWithTDIsc.......................................passed[sh]      (Time:   0s =   0.13cs +   0vs)
All Test runs complete - Warning 3 Tests FAILED
                                 0 Tests EXITED WITH ERROR
Total testing time:  46.8m (wall),  1174s (user),   331s (system)</pre>

xyce-parallel
<pre>YLIN/ylin-2port-sparam...........................................passed[sh]      (Time:   1s =   0.40cs +   0vs)
YLIN/ylin-2port-yparam-db........................................passed[sh]      (Time:   2s =   0.39cs +   0vs)
YLIN/ylin-2port-yparam-freqMult..................................passed[sh]      (Time:   5s =   1.60cs +   0vs)
YLIN/ylin-2port-yparam-ma........................................passed[sh]      (Time:   2s =   0.40cs +   0vs)
YLIN/ylin-2port-yparam-matrixFormat..............................passed[sh]      (Time:   4s =   1.20cs +   0vs)
YLIN/ylin-2port-yparam-ts1.......................................passed[sh]      (Time:   1s =   0.40cs +   0vs)
YLIN/ylin-2port-yparam...........................................passed[sh]      (Time:   2s =   0.41cs +   0vs)
YLIN/ylin-2port-zparam...........................................passed[sh]      (Time:   1s =   0.39cs +   0vs)
YLIN/ylin-5port-yparam...........................................passed[sh]      (Time:   4s =   1.07cs +   0vs)
YLIN/ISC_FD/Eiger1-1port-nonlinear...............................passed[sh]      (Time:   2s =   0.63cs +   0vs)
YLIN/ISC_FD/Eiger2-1port-linear..................................passed[sh]      (Time:   4s =   1.17cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear-ts1...........................passed[sh]      (Time:   1s =   0.66cs +   0vs)
YLIN/ISC_FD/Eiger7-2port-nonlinear...............................passed[sh]      (Time:   2s =   0.65cs +   0vs)
YLIN/ISC_FD/opAmpWithFDIsc.......................................passed[sh]      (Time:   1s =   0.34cs +   0vs)
YLIN/ISC_FD/test5................................................passed[sh]      (Time:   2s =   0.38cs +   0vs)
YLIN/ISC_TD/ErrorMessageTest.....................................passed[sh]      (Time:   1s =   0.34cs +   0vs)
YLIN/ISC_TD/opAmpWithTDIsc.......................................passed[sh]      (Time:   1s =   0.33cs +   0vs)
All Test runs complete - Warning 3 Tests FAILED
                                 0 Tests EXITED WITH ERROR
Total testing time: 122.4m (wall),  4308s (user),   670s (system)</pre>

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- fastcap
- fastcap.doc
- gotenberg
- gotenberg.hyphen
- nuweb
- python314Packages.mat2
- python314Packages.mat2.dist

  :white_check_mark: 87 packages built:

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
- photoview
- pict-rs
- plakativ
- plakativ.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- recoll (python313Packages.recoll)
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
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

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 154.96s (0:02:34) ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- recoll (python313Packages.recoll)
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.recoll
- recoll-nox
- superfile

  :white_check_mark: 55 packages built:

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
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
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
Found pkg-config: YES (/nix/store/pnsvg8avfh2nym8zg4h72qp31a710jaw-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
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

A full log can be found at /nix/build/nix-30053-2285667759/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 174.25s (0:02:54) ===================</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/pnsvg8avfh2nym8zg4h72qp31a710jaw-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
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

A full log can be found at /nix/build/nix-30053-2285667758/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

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
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/xxi545wzdsqp8va9zqxrmvxz9y42yspn-xapian-1.4.27/lib/libxapian.dylib /nix/store/wavd09hv269qzms6m60lq3kyyxhzbrw9-libxml2-2.15.1/lib/libxml2.dylib /nix/store/zw2dff0512fygk0zkqds621c41b36rz4-libxslt-1.1.45/lib/libxslt.dylib /nix/store/vipcgi5bznjjf4i0jahiagj7wnbgc8h9-zlib-1.3.1-static/lib/libz.a /nix/store/hwq55y6ykn57kcg99qldw70ssfv00cid-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/86rhcgjinamc228cy07vyhd1g629zw2s-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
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
            	Error Trace:	/nix/build/nix-30053-2285667761/source/src/internal/ui/prompt/tokenize_test.go:187
            	Error:      	Not equal:
            	            	expected: &quot;cd abc &quot;
            	            	actual  : &quot;&quot;

            	            	Diff:
            	            	--- Expected
            	            	+++ Actual
            	            	@@ -1 +1 @@
            	            	-cd abc
            	            	+
            	Test:       	Test_resolveShellSubstitution/Empty_output
        tokenize_test.go:189:
            	Error Trace:	/nix/build/nix-30053-2285667761/source/src/internal/ui/prompt/tokenize_test.go:189
            	Error:      	Should be true
            	Test:       	Test_resolveShellSubstitution/Empty_output
FAIL
FAIL	github.com/yorukot/superfile/src/internal/ui/prompt	2.889s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- recoll (python313Packages.recoll)
- python314Packages.mat2
- python314Packages.mat2.dist
- python314Packages.recoll
- recoll-nox

  :white_check_mark: 59 packages built:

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
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pyexiftool
- python313Packages.pyexiftool.dist
- python314Packages.img2pdf
- python314Packages.img2pdf.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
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
Found pkg-config: YES (/nix/store/s854fasrcpcj8x7bc0hnh9wpjgfcbwvh-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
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

A full log can be found at /nix/build/nix-5069-2320769401/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

python314Packages.mat2
<pre>
tests/test_climat2.py:22: AssertionError
_____________________________ TestHelp.test_no_arg _____________________________

self = &lt;tests.test_climat2.TestHelp testMethod=test_no_arg&gt;

    def test_no_arg(self):
        proc = subprocess.Popen(mat2_binary, stdout=subprocess.PIPE)
        stdout, _ = proc.communicate()
        self.assertIn(b&#x27;mat2 [-h] [-V]&#x27;, stdout)
        self.assertIn(b&#x27;[--unknown-members policy]&#x27;, stdout)
        self.assertIn(b&#x27;[--inplace]&#x27;, stdout)
&gt;       self.assertIn(b&#x27; [-v]&#x27;, stdout)
E       AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-members policy] [--inplace] [--no-sandbox]\n            [-L | -s]\n            [-v | -l | --check-dependencies | files ...]\n\nMetadata anonymisation toolkit 2\n\npositional arguments:\n  files                 the files to process\n\noptions:\n  -h, --help            show this help message and exit\n  -V, --verbose         show more verbose status information\n  --unknown-members policy\n                        how to handle unknown members of archive-style files\n                        (policy should be one of: abort, omit, keep) [Default:\n                        abort]\n  --inplace             clean in place, without backup\n  --no-sandbox          Disable bubblewrap&#x27;s sandboxing\n  -v, --version         show program&#x27;s version number and exit\n  -l, --list            list all supported fileformats\n  --check-dependencies  check if mat2 has all the dependencies it needs\n  -L, --lightweight     remove SOME metadata\n  -s, --show            list harmful metadata detectable by mat2 without\n                        removing them\n&quot;

tests/test_climat2.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/test_climat2.py::TestHelp::test_help - AssertionError: b&#x27; [-v] [-l]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unkno...
FAILED tests/test_climat2.py::TestHelp::test_no_arg - AssertionError: b&#x27; [-v]&#x27; not found in b&quot;usage: mat2 [-h] [-V] [--unknown-me...
================== 2 failed, 122 passed in 161.35s (0:02:41) ===================</pre>

python314Packages.recoll
<pre>C compiler for the host machine: clang (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 21.1.8 &quot;clang version 21.1.8&quot;)
C++ linker for the host machine: clang++ ld64 954.16
Host machine cpu family: aarch64
Host machine cpu: aarch64
Found pkg-config: YES (/nix/store/s854fasrcpcj8x7bc0hnh9wpjgfcbwvh-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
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

A full log can be found at /nix/build/nix-5069-2320769402/recoll-1.43.9/build/meson-logs/meson-log.txt</pre>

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
clang++  -o librecoll.39.dylib librecoll.39.dylib.p/aspell_rclaspell.cpp.o librecoll.39.dylib.p/bincimapmime_convert.cc.o librecoll.39.dylib.p/bincimapmime_mime-parsefull.cc.o librecoll.39.dylib.p/bincimapmime_mime-parseonlyheader.cc.o librecoll.39.dylib.p/bincimapmime_mime-printbody.cc.o librecoll.39.dylib.p/bincimapmime_mime.cc.o librecoll.39.dylib.p/common_cjksplitter.cpp.o librecoll.39.dylib.p/common_cnsplitter.cpp.o librecoll.39.dylib.p/common_cstr.cpp.o librecoll.39.dylib.p/common_firstmatchline.cpp.o librecoll.39.dylib.p/common_kosplitter.cpp.o librecoll.39.dylib.p/common_rclconfig.cpp.o librecoll.39.dylib.p/common_rclinit.cpp.o librecoll.39.dylib.p/common_rclutil.cpp.o librecoll.39.dylib.p/common_syngroups.cpp.o librecoll.39.dylib.p/common_textsplit.cpp.o librecoll.39.dylib.p/common_unacpp.cpp.o librecoll.39.dylib.p/common_webstore.cpp.o librecoll.39.dylib.p/index_webqueuefetcher.cpp.o librecoll.39.dylib.p/index_checkretryfailed.cpp.o librecoll.39.dylib.p/index_exefetcher.cpp.o librecoll.39.dylib.p/index_fetcher.cpp.o librecoll.39.dylib.p/index_fsfetcher.cpp.o librecoll.39.dylib.p/index_idxdiags.cpp.o librecoll.39.dylib.p/index_idxstatus.cpp.o librecoll.39.dylib.p/index_mimetype.cpp.o librecoll.39.dylib.p/index_subtreelist.cpp.o librecoll.39.dylib.p/internfile_extrameta.cpp.o librecoll.39.dylib.p/internfile_htmlparse.cpp.o librecoll.39.dylib.p/internfile_internfile.cpp.o librecoll.39.dylib.p/internfile_mh_exec.cpp.o librecoll.39.dylib.p/internfile_mh_execm.cpp.o librecoll.39.dylib.p/internfile_mh_html.cpp.o librecoll.39.dylib.p/internfile_mh_mail.cpp.o librecoll.39.dylib.p/internfile_mh_mbox.cpp.o librecoll.39.dylib.p/internfile_mh_text.cpp.o librecoll.39.dylib.p/internfile_mh_xslt.cpp.o librecoll.39.dylib.p/internfile_mimehandler.cpp.o librecoll.39.dylib.p/internfile_myhtmlparse.cpp.o librecoll.39.dylib.p/internfile_txtdcode.cpp.o librecoll.39.dylib.p/internfile_uncomp.cpp.o librecoll.39.dylib.p/query_docseq.cpp.o librecoll.39.dylib.p/query_docseqdb.cpp.o librecoll.39.dylib.p/query_docseqhist.cpp.o librecoll.39.dylib.p/query_dynconf.cpp.o librecoll.39.dylib.p/query_filtseq.cpp.o librecoll.39.dylib.p/common_plaintorich.cpp.o librecoll.39.dylib.p/query_qresultstore.cpp.o librecoll.39.dylib.p/query_recollq.cpp.o librecoll.39.dylib.p/query_reslistpager.cpp.o librecoll.39.dylib.p/query_sortseq.cpp.o librecoll.39.dylib.p/query_wasaparse.cpp.o librecoll.39.dylib.p/query_wasaparseaux.cpp.o librecoll.39.dylib.p/rcldb_daterange.cpp.o librecoll.39.dylib.p/rcldb_expansiondbs.cpp.o librecoll.39.dylib.p/rcldb_rclabstract.cpp.o librecoll.39.dylib.p/rcldb_rclabsfromtext.cpp.o librecoll.39.dylib.p/rcldb_rcldb.cpp.o librecoll.39.dylib.p/rcldb_rclndb.cpp.o librecoll.39.dylib.p/rcldb_rcldoc.cpp.o librecoll.39.dylib.p/rcldb_rcldups.cpp.o librecoll.39.dylib.p/rcldb_rclquery.cpp.o librecoll.39.dylib.p/rcldb_rclterms.cpp.o librecoll.39.dylib.p/rcldb_rclvalues.cpp.o librecoll.39.dylib.p/rcldb_searchdata.cpp.o librecoll.39.dylib.p/rcldb_searchdatatox.cpp.o librecoll.39.dylib.p/rcldb_searchdataxml.cpp.o librecoll.39.dylib.p/rcldb_stemdb.cpp.o librecoll.39.dylib.p/rcldb_stoplist.cpp.o librecoll.39.dylib.p/rcldb_synfamily.cpp.o librecoll.39.dylib.p/unac_unac.cpp.o librecoll.39.dylib.p/utils_appformime.cpp.o librecoll.39.dylib.p/utils_base64.cpp.o librecoll.39.dylib.p/utils_boolexp.cpp.o librecoll.39.dylib.p/utils_cancelcheck.cpp.o librecoll.39.dylib.p/utils_chrono.cpp.o librecoll.39.dylib.p/utils_circache.cpp.o librecoll.39.dylib.p/utils_closefrom.cpp.o librecoll.39.dylib.p/utils_cmdtalk.cpp.o librecoll.39.dylib.p/utils_conftree.cpp.o librecoll.39.dylib.p/utils_copyfile.cpp.o librecoll.39.dylib.p/utils_cpuconf.cpp.o librecoll.39.dylib.p/utils_ecrontab.cpp.o librecoll.39.dylib.p/utils_execmd.cpp.o librecoll.39.dylib.p/utils_fileudi.cpp.o librecoll.39.dylib.p/utils_fstreewalk.cpp.o librecoll.39.dylib.p/utils_hldata.cpp.o librecoll.39.dylib.p/utils_idfile.cpp.o librecoll.39.dylib.p/utils_listmem.cpp.o librecoll.39.dylib.p/utils_log.cpp.o librecoll.39.dylib.p/utils_md5.cpp.o librecoll.39.dylib.p/utils_md5ut.cpp.o librecoll.39.dylib.p/utils_mimeparse.cpp.o librecoll.39.dylib.p/utils_miniz.cpp.o librecoll.39.dylib.p/utils_netcon.cpp.o librecoll.39.dylib.p/utils_pathut.cpp.o librecoll.39.dylib.p/utils_powerstatus.cpp.o librecoll.39.dylib.p/utils_pxattr.cpp.o librecoll.39.dylib.p/utils_rclionice.cpp.o librecoll.39.dylib.p/utils_readfile.cpp.o librecoll.39.dylib.p/utils_smallut.cpp.o librecoll.39.dylib.p/utils_strmatcher.cpp.o librecoll.39.dylib.p/utils_transcode.cpp.o librecoll.39.dylib.p/utils_utf8iter.cpp.o librecoll.39.dylib.p/utils_wipedir.cpp.o librecoll.39.dylib.p/utils_x11mon.cpp.o librecoll.39.dylib.p/utils_zlibut.cpp.o librecoll.39.dylib.p/internfile_finderxattr.cpp.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/librecoll.39.dylib -compatibility_version 39 -current_version 39 /nix/store/73vfjmkpdcskkmydszc971ipihn4g2c2-xapian-1.4.27/lib/libxapian.dylib /nix/store/b9cc33qd9n38q9g98p9hiclnd25z21zj-libxml2-2.15.1/lib/libxml2.dylib /nix/store/p06yifbff3hc1h1p7pd65kbz7pnbqmwg-libxslt-1.1.45/lib/libxslt.dylib /nix/store/m1i3gmkmsdrcbm9m2axajj604rsfdna6-zlib-1.3.1-static/lib/libz.a /nix/store/z4nj80nfcllba9n6drf4axylzb24s15k-file-5.45/lib/libmagic.dylib -liconv -F/nix/store/49rnbvkp4nywgr2pqcmii0dr4sbj9zs7-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -framework CoreServices
Undefined symbols for architecture arm64:
  &quot;_IOPSCopyPowerSourcesInfo&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
  &quot;_IOPSGetProvidingPowerSourceType&quot;, referenced from:
      PowerStatus::get() in utils_powerstatus.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
