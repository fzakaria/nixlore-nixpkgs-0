From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Wed, 06 May 2026 00:05:22 +0000
Message-ID: <513864.c4384106829@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4384106829
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --additional-package docusign.passthru.tests --additional-package pdfium.passthru.tests --additional-package python314Packages.pypdfium2.passthru.tests`
Commit: `29c4045635853657de5c7ef9c0c81c66466fbffd`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 19 packages failed to build:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache

  :white_check_mark: 60 packages built:

- docuseal
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium.dev
- pdfium.passthru.tests.clang
- pdfium.passthru.tests.clang.dev
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.pypdfium2.passthru.tests.cross
- python314Packages.pypdfium2.passthru.tests.cross.dist
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 17 packages failed to build:

- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- butterfly
- butterfly.debug
- butterfly.pubcache
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- saber
- saber.debug
- saber.pubcache

  :white_check_mark: 55 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- docuseal
- megacmd
- nixpkgs-manual
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium.dev
- pdfium.passthru.tests.clang
- pdfium.passthru.tests.clang.dev
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2 (python314Packages.pypdfium2.passthru.tests.cross)
- python313Packages.pypdfium2.dist (python314Packages.pypdfium2.passthru.tests.cross.dist)
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured.dist
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin`

  :fast_forward: 3 packages marked as broken and skipped:

- docusign.passthru.tests
- python314Packages.pypdfium2.passthru.tests.cross
- python314Packages.pypdfium2.passthru.tests.cross.dist

  :x: 58 packages failed to build:

- megacmd
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfding
- pdfding.dist
- pdfium
- pdfium-full
- pdfium-full.dev
- pdfium-v8
- pdfium-v8.dev
- pdfium.dev
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.ocrmypdf_16
- python313Packages.ocrmypdf_16.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pypdfium2
- python313Packages.pypdfium2.dist
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.unstructured.dist
- python313Packages.zebrafy
- python313Packages.zebrafy.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.ocrmypdf_16
- python314Packages.ocrmypdf_16.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pypdfium2
- python314Packages.pypdfium2.dist
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-client.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.unstructured.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

bluebubbles
<pre>[        ] Found plugin flutter_local_notifications_linux at /nix/store/gyjlhcbr8imdvyjy263zr1iklrx4d1gx-pub-flutter_local_notifications_linux-6.0.0/
[   +1 ms] Found plugin flutter_image_compress_web at /nix/store/h72gja08lbghhnvnp712iri97w84ymkq-pub-flutter_image_compress_web-0.1.5/
[        ] Found plugin media_kit_libs_windows_video at /nix/store/hk2kv6w3l426kmy915ak27bc4086ym2n-pub-media_kit_libs_windows_video-1.0.10/
[        ] Found plugin geolocator_windows at /nix/store/hs8y3dbnhhw46b58a9rxpxsny6nj7a2s-pub-geolocator_windows-0.2.4/
[        ] Found plugin geolocator at /nix/store/hwrysvx94qwqydzpin7780zhmd9bkg74-pub-geolocator-13.0.3/
[        ] Found plugin tray_manager at /nix/store/i57pgnjrdcjdv7imfx2xissg1vhhbw8x-pub-tray_manager-0.3.2/
[        ] Found plugin flutter_image_compress at /nix/store/i92kcxv5nchhg9655z9qayvnyg7z1g89-pub-flutter_image_compress-2.4.0/
[        ] Found plugin google_sign_in_android at /nix/store/i9hmbz1aws6cn78w61pk7i190zqrf4ca-pub-google_sign_in_android-6.2.0/
[        ] Found plugin objectbox_flutter_libs at /nix/store/ibspcspnq66lbq5sfn9acmnibwkkhn3s-objectbox_flutter_libs-4.0.3/
[        ] Found plugin super_native_extensions at /nix/store/idkh5kqj9gi5b7lb2bld61qvd0klz29l-super_native_extensions-0.9.0-dev.6/
[   +1 ms] Found plugin google_mlkit_face_detection at /nix/store/j2k42zll2b5kqm8qhysl60w2hzk1l1kf-pub-google_mlkit_face_detection-0.12.0/
[        ] Found plugin permission_handler at /nix/store/j95cjmxmafvfa3rgnih3pnjr6d65s14z-pub-permission_handler-11.4.0/
[        ] Found plugin video_player_avfoundation at /nix/store/jc6h0izk60mbr3gpzg7bskwvmnlyc7al-pub-video_player_avfoundation-2.7.0/
[        ] Found plugin permission_handler_windows at /nix/store/jlwlxcwhz18z1flc0kffchic5pz9c07y-pub-permission_handler_windows-0.2.1/permission_handler_windows/
[        ] Found plugin shared_preferences_linux at /nix/store/k60772q0z8cgv4fjk2zplb90glb53d6q-pub-shared_preferences_linux-2.4.1/
[        ] Found plugin image_picker_ios at /nix/store/k6cxb56g70n0wvc3m7ys6gs898w28c6d-pub-image_picker_ios-0.8.12+2/
[        ] Found plugin video_player_web at /nix/store/kay53n72ah7mxlldaf7zbw8ys8ljzgl4-pub-video_player_web-2.3.4/
[        ] Found plugin app_install_date at /nix/store/khxkvjy9jncycq5yxm5yyz5grqrf4avd-pub-app_install_date-0.1.5/
[        ] Found plugin url_launcher_linux at /nix/store/knawd533hc9scicaj236w73j010k36sn-pub-url_launcher_linux-3.2.1/
[        ] Found plugin bitsdojo_window_windows at /nix/store/knhl8f5hxg8ygjk5n202</pre>

butterfly
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:482:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:422:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[        ] Shutdown hooks complete
[   +2 ms] exiting with code 1</pre>

crewai
<pre>    )
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/rag/chromadb/constants.py&quot;, line 11, in &lt;module&gt;
    DEFAULT_STORAGE_PATH: Final[str] = db_storage_path()
                                       ~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/crewai/utilities/paths.py&quot;, line 19, in db_storage_path
    data_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 726, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/pathlib/_local.py&quot;, line 722, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: &#x27;&quot;&#x27;</pre>

pdfium-full
<pre>SUCCESS: xfa_node
SUCCESS: xfa_signature_pseudomodel
SUCCESS: xfa_subform
SUCCESS: xfa_template
SUCCESS: xfa_tree
SUCCESS: xfa_variables

Unexpected Successes:
/build/src/testing/resources/javascript/xfa_specific/resolve_nodes_1.pdf

Summary of Failures:
/build/src/testing/resources/javascript/util_printd.in

Test cases executed: 106
  Successes: 104
  Suppressed: 1
  Surprises: 1
  Failures: 1

Test cases not executed: 0</pre>

pdfium-v8
<pre>-Alert: mm/dd/yyyy HH:MM:ss: 07/03/1900 15:59:58
+Alert: mm/dd/yyyy HH:MM:ss: 07/03/1900 14:59:58
 Alert: mm/dd/yyyy HH:MM:ss: 09/04/2015 14:59:58
 Alert: mm/dd/yyyy HH:MM:ss: 12/09/2015 15:59:58
 Alert: mm/dd/yyyy HH:MM:ss: 07/06/2014 01:59:58

SUCCESS: util_printx
SUCCESS: util_scand
SUCCESS: v8_features

Summary of Failures:
/build/src/testing/resources/javascript/util_printd.in

Test cases executed: 47
  Successes: 44
  Suppressed: 2
  Surprises: 0
  Failures: 1

Test cases not executed: 59</pre>

python313Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 9.18s =========================</pre>

python314Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 3.32s =========================</pre>

saber
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[        ] Shutdown hooks complete
[   +2 ms] exiting with code 1</pre>

---

Error logs: `aarch64-linux`

bluebubbles
<pre>[   +1 ms] Found plugin flutter_keyboard_visibility_linux at /nix/store/gk3knwcp6m0vz7dbrlgk7ccdy87x1x90-pub-flutter_keyboard_visibility_linux-1.0.0/
[  +12 ms] Found plugin flutter_image_compress at /nix/store/hk1w78dsy9dvv103jhhjnjhg8g3air5l-pub-flutter_image_compress-2.4.0/
[   +2 ms] Found plugin local_auth_windows at /nix/store/hq38vmym9vjmqgrks58i2i5bdwvsfm40-pub-local_auth_windows-1.0.11/
[   +4 ms] Found plugin path_provider_linux at /nix/store/i590s711hggaaxr74kmn8lb7sinlgk4f-pub-path_provider_linux-2.2.1/
[   +3 ms] Found plugin fast_contacts at /nix/store/ibhfhjycymzv83ar4kvp05fprbh2njcl-pub-fast_contacts-4.0.0/
[   +2 ms] Found plugin geolocator at /nix/store/ixg0lsw5qlvj2czhn2iwq1wpzw6ahpw4-pub-geolocator-13.0.3/
[   +2 ms] Found plugin flutter_keyboard_visibility_web at /nix/store/ja0i9hga4jy0kb2cbsqqv6k43vmph4dz-pub-flutter_keyboard_visibility_web-2.0.0/
[   +3 ms] Found plugin system_tray at /nix/store/jhpwdgmm3cadnamnpgdi9lfrrf99mxx1-system-tray-2.0.3/
[   +3 ms] Found plugin video_player_web at /nix/store/jkr593m3kz81q098w6gshd285qd2dzvi-pub-video_player_web-2.3.4/
[   +1 ms] Found plugin permission_handler_windows at /nix/store/jlwlxcwhz18z1flc0kffchic5pz9c07y-pub-permission_handler_windows-0.2.1/permission_handler_windows/
[   +1 ms] Found plugin objective_c at /nix/store/jq4ckgw5brz873sry7692i48bkk7cwc9-pub-objective_c-7.0.0/
[   +2 ms] Found plugin wakelock_plus at /nix/store/k411b4v3jb4ii6bqhzxjvc7ml7wbmvg2-pub-wakelock_plus-1.2.10/
[   +3 ms] Found plugin connectivity_plus at /nix/store/k9drci07s5hsdjlk8kan5fvzp1ndq6wg-pub-connectivity_plus-6.1.3/
[   +4 ms] Found plugin pointer_interceptor at /nix/store/kv7dihrq9v2w33gv7yd3bwkkv34ranqi-pub-pointer_interceptor-0.10.1+2/
[   +1 ms] Found plugin emoji_picker_flutter at /nix/store/kw6pg32yj6ik9ffp8whs966nrqgm2g9d-pub-emoji_picker_flutter-4.3.0/
[   +1 ms] Found plugin share_plus at /nix/store/kwpqvm6mxp9n6qi0iiwrv698cng85gdi-pub-share_plus-10.1.4/
[   +2 ms] Found plugin record_linux at /nix/store/lf8wyw2cmlxvnlbviq260s7whiq2qbnf-pub-record_linux-0.7.2/
[   +2 ms] Found plugin google_mlkit_commons at /nix/store/lik0p4mjdq5n18a2gg7qc7g6qj2hfp3c-pub-google_mlkit_commons-0.9.0/
[   +5 ms] Found plugin flutter_native_splash at /nix/store/lrgd38smvbqwj19qynz0xyq0bpqar3pc-pub-flutter_native_splash-2.4.4/
[   +1 ms] Found plugin flutter_image_co</pre>

butterfly
<pre>[        ] Found plugin url_launcher_ios at /nix/store/hhj3mj29ylrh7l27w1vzbya1ibf90g1b-pub-url_launcher_ios-6.4.1/
[        ] Found plugin url_launcher_android at /nix/store/h0jg2qinhqqwg9w9zr6h0dd3n8f3k5r7-pub-url_launcher_android-6.3.29/
[   +5 ms] Found plugin pdfium_flutter at /nix/store/n16hraiv6s74ym1qrrk46x5yw03hzym8-pdfium_flutter-0.1.9/
[   +3 ms] Found plugin file_picker at /nix/store/70gn2mkfimz0dqpnqchnc6c4wn6djs7i-file_picker-11.0.1/
[   +1 ms] Found plugin flutter_plugin_android_lifecycle at /nix/store/prrk0hkxgq0127j539kw9clcfkdv45yg-pub-flutter_plugin_android_lifecycle-2.0.34/
[   +6 ms] Found plugin network_info_plus at /nix/store/gpn6v166yqmp0hwq1gf20xy4cmybhr57-pub-network_info_plus-7.0.0/
[   +4 ms] Found plugin super_native_extensions at /nix/store/kl8nhrn2ksvq4367dgzbws00a8pjnmzn-super_native_extensions-0.9.1/super_native_extensions/
[   +1 ms] Found plugin device_info_plus at /nix/store/6bmggcfwfc5jzr95izz3azlv3hch7b4g-pub-device_info_plus-12.4.0/
[   +5 ms] Found plugin irondash_engine_context at /nix/store/8360ixs3rvwmmk69xk6b5rhga5p68xnw-pub-irondash_engine_context-0.5.5/engine_context/dart/
[   +3 ms] Found plugin dynamic_color at /nix/store/vnfbiw1jg1ydsny2rwgmahqv51xrsgv5-pub-dynamic_color-1.8.1/
[        ] Found plugin cryptography_flutter_plus at /nix/store/pv657azbxrnz6bxc36b9029z9iymg73y-pub-cryptography_flutter_plus-3.0.0/
[   +5 ms] Found plugin window_manager at /nix/store/zvm95s4rkspn9z1fp3mzy6qiajxaa8as-pub-window_manager-0.5.1/
[        ] Found plugin screen_retriever at /nix/store/ak5cgabcvdn8i0klnkxi4y369y7gm86q-pub-screen_retriever-0.2.0/
[        ] Found plugin screen_retriever_windows at /nix/store/1rbsjk8pmklywf0ixsd863mb50g738mx-pub-screen_retriever_windows-0.2.0/
[   +1 ms] Found plugin screen_retriever_macos at /nix/store/ph8r2yzfapi4agbx5krkmvgfxv5kzjln-pub-screen_retriever_macos-0.2.0/
[        ] Found plugin screen_retriever_linux at /nix/store/x2pwhg85b0av93x3mjyqnnwcajmh7d1w-pub-screen_retriever_linux-0.2.0/
[   +3 ms] Found plugin flutter_secure_storage at /nix/store/ahb99pzciwx0is44dsjvhbs0vw703ppg-pub-flutter_secure_storage-10.0.0/
[        ] Found plugin flutter_secure_storage_windows at /nix/store/hzbynymsa0vklv9pm15ynx8q1h45q9iw-pub-flutter_secure_storage_windows-4.1.0/
[   +1 ms] Found plugin flutter_secure_storage_web at /nix/store/6l838ssykgrg0vgjqk3scn7979bal4yc-pub-flutter_secure_storage_web-2.1.0/
[        ] Found plugin flutter_secure_storage_linux at /nix/store/30</pre>

pdfium-full
<pre>SUCCESS: xfa_subform
SUCCESS: bug_991899
SUCCESS: xfa_template
SUCCESS: bug_980161
SUCCESS: cross_engine_apply
SUCCESS: xfa_items

Unexpected Successes:
/build/src/testing/resources/javascript/xfa_specific/resolve_nodes_1.pdf

Summary of Failures:
/build/src/testing/resources/javascript/util_printd.in

Test cases executed: 106
  Successes: 104
  Suppressed: 1
  Surprises: 1
  Failures: 1

Test cases not executed: 0</pre>

pdfium-v8
<pre>@@ -1,2 +1,3 @@
+Unsupported feature: XFA.
 Alert: Starting ...
 Alert: Firing ...

SUCCESS: bug_959274_1
SUCCESS: bug_1447268
SUCCESS: array_buffer
SUCCESS: bug_1358075

Summary of Failures:
/build/src/testing/resources/javascript/util_printd.in

Test cases executed: 47
  Successes: 44
  Suppressed: 2
  Surprises: 0
  Failures: 1

Test cases not executed: 59</pre>

python313Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 7.29s =========================</pre>

python314Packages.zebrafy
<pre>        &quot;&quot;&quot;Test PDF to ZPL with set width and height.&quot;&quot;&quot;
        gf_zpl = ZebrafyPDF(self.static_test_pdf, width=720, height=1280).to_zpl()
&gt;       self.assertEqual(gf_zpl, self._read_static_file(&quot;test_pdf_width_height.zpl&quot;))
E       AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27; != &#x27;^XA\[21671 chars]ffffc7fc007803e001ffffffffffffffffffffffffffff[439151 chars]XZ\n&#x27;

tests/test_zebrafy_pdf.py:240: AssertionError
=========================== short test summary info ============================
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_ascii_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_b64_zpl - AssertionError: &#x27;^XA\[7952 chars]wYDAHn/jxHEQP58Z8c////////////////////////...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_default_zpl - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_z64_zpl - AssertionError: &#x27;^XA\[34 chars]ztvX+QG9d9J/jQ7LFA+rwGuRpn15sKQYZcm3ApqUtFib...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_high - AssertionError: &#x27;^XA\[47839 chars]e1fc7e07fff83ff0783ff81e0ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_dpi_low - AssertionError: &#x27;^XA\[3468 chars]fffff5ffffffffffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_rotation - AssertionError: &#x27;^XA\[12466 chars]fffffdffffffffc619fffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_split_pages - AssertionError: &#x27;^XA\[11911 chars]0c01e7fe3c471103f9f19f1cfffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_string_line_break - AssertionError: &#x27;^XA\[12207 chars]0c01e7fe3c471103f9f19f1cfffffffffffff\nff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_high - AssertionError: &#x27;^XA\[11604 chars]e3fffc003ffffc7f001001801ffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_threshold_low - AssertionError: &#x27;^XA\[12539 chars]c3cff9ff9f9cfffffffffffffffffffffffffffff...
FAILED tests/test_zebrafy_pdf.py::TestZebrafyPDF::test_pdf_to_zpl_width_height - AssertionError: &#x27;^XA\[21671 chars]ffffcffc007803e001fffffffffffffffffffffff...
======================== 12 failed, 68 passed in 7.48s =========================</pre>

saber
<pre>           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:491:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     FlutterCommandRunner.run.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:307:33)
           &lt;asynchronous suspension&gt;
           #11     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:104:11)
           &lt;asynchronous suspension&gt;
           #12     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #13     main (package:flutter_tools/executable.dart:103:3)
           &lt;asynchronous suspension&gt;

[   +2 ms] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[   +6 ms] exiting with code 1</pre>

---

Error logs: `aarch64-darwin`

pdfium
<pre>&lt;command line&gt;:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
2 warnings generated.
[544/545] CXX obj/third_party/fx_agg/agg_rasterizer_scanline_aa.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: unknown warning option &#x27;-Wno-unsafe-buffer-usage-in-static-sized-array&#x27;; did you mean &#x27;-Wno-unsafe-buffer-usage-in-container&#x27;? [-Wunknown-warning-option]
In file included from &lt;built-in&gt;:545:
&lt;command line&gt;:5:9: warning: &#x27;_LIBCPP_HARDENING_MODE&#x27; macro redefined [-Wmacro-redefined]
    5 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
&lt;command line&gt;:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
2 warnings generated.
[545/545] SOLINK libpdfium.dylib libpdfium.dylib.TOC
FAILED: [code=126] libpdfium.dylib libpdfium.dylib.TOC
TOOL_VERSION=1778023799 ../../build/toolchain/apple/linker_driver.py -Wcrl,otoolpath,../../../../../../../store/ap6rykfmcsiv95vczv0x01j199s4ja24-chromium-clang-21.1.8/bin/llvm-otool -Wcrl,nmpath,../../../../../../../store/ap6rykfmcsiv95vczv0x01j199s4ja24-chromium-clang-21.1.8/bin/llvm-nm -Wcrl,tocname,&quot;./libpdfium.dylib.TOC&quot; -Wcrl,driver,../../../../../../../store/ap6rykfmcsiv95vczv0x01j199s4ja24-chromium-clang-21.1.8/bin/clang++ -B /nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/bin/ -Wcrl,strippath,../../../../../../../store/ap6rykfmcsiv95vczv0x01j199s4ja24-chromium-clang-21.1.8/bin/llvm-strip -Wcrl,installnametoolpath,../../../../../../../store/ap6rykfmcsiv95vczv0x01j199s4ja24-chromium-clang-21.1.8/bin/llvm-install-name-tool -shared -Wl,-no_warn_duplicate_libraries --target=arm64-apple-macos -Wl,-fixup_chains -no-canonical-prefixes -Wl,-dead_strip -isysroot ../../../../../../../store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacos-version-min=14.0 -Wl,-fatal_warnings -Wl,-ObjC -L/nix/store/1v37g01hwanxbvvwn8f9v78k0kmw5ww9-freetype-2.14.2/lib -L/nix/store/kpwwrk0mfs3m8xmsk22qgnn8p9yfh88y-icu4c-76.1/lib -L/nix/store/y18yn9qs7b9fp5l233m86wclrl8lawc8-lcms2-2.18/lib -L/nix/store/mjpqdcg4i96j8dvmn4kzfln3m3085dx7-openjpeg-2.5.4/lib -L/nix/store/k9xsc8mw07wgbaxxdkni3206rb95cjvl-harfbuzz-12.3.0/lib -o &quot;./libpdfium.dylib&quot; &quot;@./libpdfium.dylib.rsp&quot;
sh: ../../build/toolchain/apple/linker_driver.py: /usr/bin/env: bad interpreter: Operation not permitted
ninja: build stopped: subcommand failed.</pre>

pdfium-full
<pre>SUCCESS: bug_1047914
SUCCESS: xfa_container
SUCCESS: bug_1052786
SUCCESS: bug_1042915
SUCCESS: bug_993771
SUCCESS: instance_manager

Unexpected Successes:
/nix/var/nix/builds/nix-9440-3235218840/src/testing/resources/javascript/xfa_specific/resolve_nodes_1.pdf

Summary of Failures:
/nix/var/nix/builds/nix-9440-3235218840/src/testing/resources/javascript/util_printd.in

Test cases executed: 106
  Successes: 104
  Suppressed: 1
  Surprises: 1
  Failures: 1

Test cases not executed: 0</pre>

pdfium-v8
<pre>SUCCESS: apply
SUCCESS: document_properties
SUCCESS: foreground_task
SUCCESS: util_bytetochar
SUCCESS: bug_1447268
SUCCESS: field_properties
SUCCESS: bug_1445426
SUCCESS: bug_494057
SUCCESS: bug_492_1

Summary of Failures:
/nix/var/nix/builds/nix-9639-1469997025/src/testing/resources/javascript/util_printd.in

Test cases executed: 47
  Successes: 44
  Suppressed: 2
  Surprises: 0
  Failures: 1

Test cases not executed: 59</pre>
