From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.5.0 -> 5.6.0
Date: Sat, 21 Mar 2026 21:29:13 +0000
Message-ID: <499899.c4104462925@nixpkgs.nixlore.dev>
In-Reply-To: <499899@nixpkgs.nixlore.dev>
References: <499899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499899#issuecomment-4104462925
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499899`
Commit: `6c2c08e3272f99f878ca665e4871921b53bb9807`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pdfding
- pdfding.dist

  :white_check_mark: 45 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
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
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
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
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- pdfding
- pdfding.dist

  :white_check_mark: 40 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- open-webui
- open-webui.dist
- paperless-ngx
- paperless-ngx.dist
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
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- pdfding
- pdfding.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

  :white_check_mark: 36 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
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
- python314Packages.zebrafy
- python314Packages.zebrafy.dist
- tocpdf
- tocpdf.dist

---

Error logs: `x86_64-linux`

pdfding
<pre>mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_QCMS.5e5ba33e8602&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_QCMS.5e5ba33e8602&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.br&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.br&#x27; are the same file
Successfully removed hash from pdfjs files
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pdfding-1.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdfding-1.4.1...OK
Repacking wheel as ./pdfding-1.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdfding-1.4.1-py3-none-any.whl
  - markdown==3.10 not satisfied by version 3.10.2</pre>

---

Error logs: `aarch64-linux`

pdfding
<pre>mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_OPENJPEG.7fed29f8f124&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.br&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.br&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.gz&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.gz&#x27; are the same file
Successfully removed hash from pdfjs files
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pdfding-1.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdfding-1.4.1...OK
Repacking wheel as ./pdfding-1.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdfding-1.4.1-py3-none-any.whl
  - markdown==3.10 not satisfied by version 3.10.2</pre>

---

Error logs: `aarch64-darwin`

pdfding
<pre>mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.gz&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474.gz&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_QCMS.5e5ba33e8602&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_PDFJS_QCMS.5e5ba33e8602&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.gz&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_OPENJPEG.c648878b4840.gz&#x27; are the same file
mv: &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; and &#x27;pdfding/staticfiles/pdfjs/web/wasm/LICENSE_QCMS.b7396a95c474&#x27; are the same file
Successfully removed hash from pdfjs files
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pdfding-1.4.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-81167-3797935531/source/dist /nix/var/nix/builds/nix-81167-3797935531/source
Unpacking to: unpacked/pdfding-1.4.1...OK
Repacking wheel as ./pdfding-1.4.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-81167-3797935531/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdfding-1.4.1-py3-none-any.whl
  - markdown==3.10 not satisfied by version 3.10.2</pre>
