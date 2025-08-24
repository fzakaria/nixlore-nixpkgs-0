From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rapidocr-onnxruntime: fix build
Date: Sun, 24 Aug 2025 04:35:52 +0000
Message-ID: <436289.c3217765297@nixpkgs.nixlore.dev>
In-Reply-To: <436289@nixpkgs.nixlore.dev>
References: <436289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436289#issuecomment-3217765297
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436289`
Commit: `bbb3c208e10322033dce520ee192e493faa046f8`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- open-webui
- open-webui.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 6 packages built:

- owocr
- owocr.dist
- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- open-webui
- open-webui.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

  :white_check_mark: 4 packages built:

- python312Packages.rapidocr-onnxruntime
- python312Packages.rapidocr-onnxruntime.dist
- python313Packages.rapidocr-onnxruntime
- python313Packages.rapidocr-onnxruntime.dist

---

Error logs: `x86_64-linux`

docling
<pre>copying build/lib/docling/pipeline/__init__.py -> build/bdist.linux-x86_64/wheel/./docling/pipeline
creating build/bdist.linux-x86_64/wheel/docling/chunking
copying build/lib/docling/chunking/__init__.py -> build/bdist.linux-x86_64/wheel/./docling/chunking
creating build/bdist.linux-x86_64/wheel/docling/backend
copying build/lib/docling/backend/pdf_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/html_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
creating build/bdist.linux-x86_64/wheel/docling/backend/xml
copying build/lib/docling/backend/xml/jats_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend/xml
copying build/lib/docling/backend/xml/__init__.py -> build/bdist.linux-x86_64/wheel/./docling/backend/xml
copying build/lib/docling/backend/xml/uspto_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend/xml
copying build/lib/docling/backend/docling_parse_v2_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
creating build/bdist.linux-x86_64/wheel/docling/backend/json
copying build/lib/docling/backend/json/__init__.py -> build/bdist.linux-x86_64/wheel/./docling/backend/json
copying build/lib/docling/backend/json/docling_json_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend/json
copying build/lib/docling/backend/pypdfium2_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/msexcel_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/md_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/csv_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/docling_parse_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/abstract_backend.py -> build/bdist.linux-x86_64/wheel/./d</pre>

python312Packages.docling
<pre>copying build/lib/docling/utils/profiling.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/utils/glm_utils.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/utils/model_downloader.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/utils/layout_postprocessor.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/utils/accelerator_utils.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/utils/export.py -> build/bdist.linux-x86_64/wheel/./docling/utils
copying build/lib/docling/py.typed -> build/bdist.linux-x86_64/wheel/./docling
copying build/lib/docling/document_converter.py -> build/bdist.linux-x86_64/wheel/./docling
creating build/bdist.linux-x86_64/wheel/docling/backend
copying build/lib/docling/backend/docling_parse_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
creating build/bdist.linux-x86_64/wheel/docling/backend/json
copying build/lib/docling/backend/json/__init__.py -> build/bdist.linux-x86_64/wheel/./docling/backend/json
copying build/lib/docling/backend/json/docling_json_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend/json
copying build/lib/docling/backend/msexcel_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/docling_parse_v4_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/html_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/md_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/pypdfium2_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/msword_backend.py -> build/bdist.linux-x86_64/wheel/./docling/backend
copying build/lib/docling/backend/__init__.py -> build/bd</pre>

---

Error logs: `aarch64-darwin`

docling
<pre>copying build/lib/docling/pipeline/vlm_pipeline.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/pipeline
copying build/lib/docling/document_converter.py -> build/bdist.macosx-11.3-arm64/wheel/./docling
copying build/lib/docling/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./docling
creating build/bdist.macosx-11.3-arm64/wheel/docling/utils
copying build/lib/docling/utils/orientation.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/accelerator_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/glm_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/locks.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/__init__.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/export.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/model_downloader.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/api_image_request.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/visualization.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/utils.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/layout_postprocessor.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/ocr_utils.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
copying build/lib/docling/utils/profiling.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/utils
creating build/bdist.macosx-11.3-arm64/wheel/docling/backend
copying build/lib/docling/backend/pdf_backend.py -> build/bdist.macosx-11.3-arm64/wheel/./docling/backend
copying build/lib/docling/ba</pre>
