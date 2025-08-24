From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.docling: 2.43.0 -> 2.47.1; fix build
Date: Sun, 24 Aug 2025 17:37:32 +0000
Message-ID: <436319.c3218258985@nixpkgs.nixlore.dev>
In-Reply-To: <436319@nixpkgs.nixlore.dev>
References: <436319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436319#issuecomment-3218258985
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436319`
Commit: `96283048a6e3b7f766dd8954b0730fe3052075f8`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 18 packages built:

- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 20 packages built:

- docling (python313Packages.docling)
- docling.dist (python313Packages.docling.dist)
- python312Packages.deepsearch-toolkit
- python312Packages.deepsearch-toolkit.dist
- python312Packages.docling
- python312Packages.docling-core
- python312Packages.docling-core.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.docling-parse
- python312Packages.docling-parse.dist
- python312Packages.docling.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist

---

Error logs: `x86_64-linux`

docling
<pre>            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header('Transfer-encoding'))
            except OSError as err: # timeout error
>               raise URLError(err)
E               urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>

/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/urllib/request.py:1322: URLError
------------------------------ Captured log call -------------------------------
WARNING  easyocr.easyocr:easyocr.py:251 Downloading detection model, please wait. This may take several minutes depending upon your network connection.
=============================== warnings summary ===============================
tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents
  /build/source/docling/pipeline/threaded_standard_pdf_pipeline.py:317: DeprecationWarning: Field `generate_table_images` is deprecated. To obtain table images, set `PdfPipelineOptions.generate_page_images = True` before conversion and then use the `TableItem.get_image` function.
    or self.pipeline_options.generate_table_images

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_threaded_pipeline.py::test_pipeline_comparison - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
= 2 failed, 63 passed, 1 skipped, 22 deselected, 2 xpassed, 1 warning in 59.63s =</pre>

python312Packages.docling
<pre>            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header('Transfer-encoding'))
            except OSError as err: # timeout error
>               raise URLError(err)
E               urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>

/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/urllib/request.py:1347: URLError
------------------------------ Captured log call -------------------------------
WARNING  easyocr.easyocr:easyocr.py:251 Downloading detection model, please wait. This may take several minutes depending upon your network connection.
=============================== warnings summary ===============================
tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents
  /build/source/docling/pipeline/threaded_standard_pdf_pipeline.py:317: DeprecationWarning: Field `generate_table_images` is deprecated. To obtain table images, set `PdfPipelineOptions.generate_page_images = True` before conversion and then use the `TableItem.get_image` function.
    or self.pipeline_options.generate_table_images

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_threaded_pipeline.py::test_pipeline_comparison - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name resolution>
= 2 failed, 63 passed, 1 skipped, 22 deselected, 1 xfailed, 1 xpassed, 1 warning in 65.12s (0:01:05) =</pre>

---

Error logs: `x86_64-darwin`

docling
<pre>            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header('Transfer-encoding'))
            except OSError as err: # timeout error
>               raise URLError(err)
E               urllib.error.URLError: <urlopen error [Errno 8] nodename nor servname provided, or not known>

/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/urllib/request.py:1322: URLError
------------------------------ Captured log call -------------------------------
WARNING  easyocr.easyocr:easyocr.py:251 Downloading detection model, please wait. This may take several minutes depending upon your network connection.
=============================== warnings summary ===============================
tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents
  /private/tmp/nix-build-python3.13-docling-2.47.1.drv-0/source/docling/pipeline/threaded_standard_pdf_pipeline.py:317: DeprecationWarning: Field `generate_table_images` is deprecated. To obtain table images, set `PdfPipelineOptions.generate_page_images = True` before conversion and then use the `TableItem.get_image` function.
    or self.pipeline_options.generate_table_images

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_threaded_pipeline.py::test_threaded_pipeline_multiple_documents - huggingface_hub.errors.LocalEntryNotFoundError: An error happened while trying to locate the files on the Hub and we cannot find the appropriate snapshot folder for the specified revision on the local disk. Please check your internet connection and try again.
FAILED tests/test_threaded_pipeline.py::test_pipeline_comparison - urllib.error.URLError: <urlopen error [Errno 8] nodename nor servname provided, or not known>
= 2 failed, 63 passed, 1 skipped, 22 deselected, 2 xpassed, 1 warning in 31.16s =</pre>

python312Packages.docling-jobkit
<pre>Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

---

Error logs: `aarch64-darwin`

python312Packages.docling-jobkit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/source/dist /private/tmp/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.12-docling-jobkit-1.2.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>

python313Packages.docling-jobkit
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built docling_jobkit-1.2.0-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/source/dist /private/tmp/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/source
Unpacking to: unpacked/docling_jobkit-1.2.0...OK
Repacking wheel as ./docling_jobkit-1.2.0-py3-none-any.whl...OK
/private/tmp/nix-build-python3.13-docling-jobkit-1.2.0.drv-0/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_jobkit-1.2.0-py3-none-any.whl
  - pandas~=2.2.3 not satisfied by version 2.3.1</pre>
