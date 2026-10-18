From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfium: 8066 -> 8110; devendorize more libraries
Date: Sun, 18 Oct 2026 05:13:48 +0000
Message-ID: <575442.c6245993940@nixpkgs.nixlore.dev>
In-Reply-To: <575442@nixpkgs.nixlore.dev>
References: <575442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575442#issuecomment-6245993940
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575442 --additional-package pdfium.tests`
Commit: `9b9added8e6cdc34ed3369306ed8b508af3286d8`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- alpaca
- convertx
- docling-serve
- open-webui
- python313Packages.docling-serve
- python314Packages.docling-serve
- stump
- tocpdf

  :white_check_mark: 5 tests built:

- pdfium.tests.clang
- pdfium.tests.cmake
- pdfium.tests.cross
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)

  :white_check_mark: 53 packages built:

- aclpubcheck
- adscan
- bluebubbles
- butterfly
- crewai
- docling
- docuseal
- markitdown
- markitdown-mcp
- megacmd
- ocrmypdf
- paperless-ngx
- pdfding
- pdfium
- pretix
- python313Packages.camelot
- python313Packages.crewai
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.crewai
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- saber
- scantpaper
- tts-mod-vault
- unstructured-api
- xsser

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- alpaca
- convertx
- crewai
- docling-serve
- open-webui
- python313Packages.crewai
- python313Packages.docling-serve
- python313Packages.layoutparser
- python313Packages.pdfplumber
- python314Packages.crewai
- python314Packages.docling-serve
- tocpdf

  :white_check_mark: 4 tests built:

- pdfium.tests.clang
- pdfium.tests.cmake
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)

  :white_check_mark: 42 packages built:

- aclpubcheck
- bluebubbles
- butterfly
- docling
- docuseal
- markitdown-mcp
- megacmd
- ocrmypdf
- paperless-ngx
- pdfding
- pdfium
- pretix
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.llama-index-readers-docling
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- saber
- scantpaper
- stump
- tts-mod-vault
- xsser

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- open-webui
- tocpdf

  :white_check_mark: 3 tests built:

- pdfium.tests.cmake
- pdfium.tests.integration
- pdfium.tests.pypdfium2 (python314Packages.pypdfium2)

  :white_check_mark: 39 packages built:

- aclpubcheck
- docling
- markitdown
- markitdown-mcp
- megacmd
- ocrmypdf
- paperless-ngx
- pdfding
- pdfium
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.llama-index-readers-docling
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.pdfplumber
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- unstructured-api

---

Error logs: `x86_64-linux`

alpaca
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;mimeinfoPreFixupPhase&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5
checking for references to /build/ in /nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5...
patching script interpreter paths in /nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5
/nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/kzin5q9dwi740yl96pg46z4g867xpaw4-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/zn3r9nllhmi06dv2nsmnm5g63ha43i8d-xdg-utils-1.2.1/bin:/nix/store/md39cbfcxl0p8mzm2hi91bkv53fkjs2s-ollama-0.40.4/bin</pre>

docling-serve
<pre>adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/8baal5q22m34fkx60nggilnrn3fbsbay-open-webui-0.12.3/lib /nix/store/8baal5q22m34fkx60nggilnrn3fbsbay-open-webui-0.12.3/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/8baal5q22m34fkx60nggilnrn3fbsbay-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/88raxqhjdyfh85kdkl4970mgaggs7scq-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/wnxl2v5a9rm80kixrg45k99d0s78zqsv-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/mw0ig85pzph4iz82jq9jgrxcan8sgbsv-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
281 _eval /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
220 runHook /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1666 fixupPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1771 runPhase /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1826 genericBuild /nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

stump
<pre>   Compiling oorandom v11.1.3
   Compiling pathdiff v0.2.1
   Compiling anes v0.1.6
   Compiling criterion v0.5.1
   Compiling open v5.3.0
   Compiling zvariant v3.15.2
   Compiling dbus-secret-service v4.0.3
   Compiling stump_desktop v0.1.10 (/build/source/apps/desktop/src-tauri)
   Compiling tokio-test v0.4.4
   Compiling gethostname v1.0.2
   Compiling temp-env v0.3.6
   Compiling os_info v3.5.1
   Compiling uuid v0.8.2
   Compiling os_pipe v1.2.1
   Compiling shared_child v1.0.0
   Compiling sys-locale v0.3.1
   Compiling discord-rich-presence v0.2.3
   Compiling keyring v3.6.3
   Compiling zbus_names v2.6.1
   Compiling integrations v0.1.10 (/build/source/crates/integrations/notification)</pre>

---

Error logs: `aarch64-linux`

alpaca
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Removing /nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;mimeinfoPreFixupPhase&quot;}
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5
checking for references to /build/ in /nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5...
patching script interpreter paths in /nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5
/nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5/bin/alpaca_search_provider: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5/bin
Rewriting #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3 to #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8
wrapping `/nix/store/irv8b7l28230vpn7aqxvmkgmzv0kws9s-alpaca-9.2.5/bin/alpaca&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/v4j60vm5vnll4fc7897q03syklwdqlxh-xdg-utils-1.2.1/bin:/nix/store/9gqv76iik29xhds41azpghwx7wajkmym-ollama-0.40.4/bin</pre>

docling-serve
<pre>adding &#x27;docling_serve/tools/debug_ray_state.py&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/METADATA&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/WHEEL&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/entry_points.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/top_level.txt&#x27;
adding &#x27;docling_serve-1.29.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built docling_serve-1.29.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_serve-1.29.0...OK
Repacking wheel as ./docling_serve-1.29.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_serve-1.29.0-py3-none-any.whl
  - websockets&lt;17.0,&gt;=14.0 not satisfied by version 17.0.1</pre>

open-webui
<pre>stripping (with command strip and flags -S -p) in /nix/store/q1hyfk8ha909lrpzv852wgialzqi75hf-open-webui-0.12.3/lib /nix/store/q1hyfk8ha909lrpzv852wgialzqi75hf-open-webui-0.12.3/bin
Rewriting #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8/bin/python3.14 to #!/nix/store/lq2fsnmg0q3y0vlxn91w8s8wvj1m6fld-python3-3.14.8
wrapping `/nix/store/q1hyfk8ha909lrpzv852wgialzqi75hf-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/0cyf9jrj2hzjacfyb1hqcgrkhzjc5zii-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/r1dlgsvijivj3j3s8maibhl9fsblbwff-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/fg5pf8rm35nil870b0n0pcnwca88mxxf-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/fg5pf8rm35nil870b0n0pcnwca88mxxf-wrap-python-hook/nix-support/setup-hook
264 _callImplicitHook /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
281 _eval /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
220 runHook /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
1666 fixupPhase /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
1771 runPhase /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
1826 genericBuild /nix/store/49cnv1lz3hiybz55z8lm8i401iqrpqyw-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---

open-webui
<pre>stripping (with command strip and flags -S) in /nix/store/9palaknxh2i6hmaq8703fw7v71xbgjmm-open-webui-0.12.3/lib /nix/store/9palaknxh2i6hmaq8703fw7v71xbgjmm-open-webui-0.12.3/bin
Rewriting #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8/bin/python3.14 to #!/nix/store/0jb1qn7qnpbz8774mq5k2c1p84gp0x76-python3-3.14.8
wrapping `/nix/store/9palaknxh2i6hmaq8703fw7v71xbgjmm-open-webui-0.12.3/bin/open-webui&#x27;...

Builder called die: makeWrapper doesn&#x27;t understand the arg --set FRONTEND_BUILD_DIR /nix/store/gq42dyc3w2mgyyx5k2whg4bc9scbilmi-open-webui-frontend-0.12.3/share/open-webui
Backtrace:
197 makeShellWrapper /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
236 wrapProgramShell /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
224 wrapProgram /nix/store/31s5k66q35jahgjgd86azshrw03h84xy-make-shell-wrapper-hook/nix-support/setup-hook
117 wrapPythonProgramsIn /nix/store/4pxf2s3bj73m9565cbxk26nhcfkrj6n3-wrap-python-hook/nix-support/setup-hook
4 wrapPythonPrograms /nix/store/4pxf2s3bj73m9565cbxk26nhcfkrj6n3-wrap-python-hook/nix-support/setup-hook
272 _callImplicitHook /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
289 _eval /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
228 runHook /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1674 fixupPhase /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1779 runPhase /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1834 genericBuild /nix/store/4gqzn5ia76rp74p8fb6nvry3arbn3l7j-stdenv-darwin/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
