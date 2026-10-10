From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Sat, 10 Oct 2026 07:37:01 +0000
Message-ID: <571912.c6095186650@nixpkgs.nixlore.dev>
In-Reply-To: <571912@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912#issuecomment-6095186650
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571912`
Commit: `6c1afaf3b1028c953d90becd3c78fbb956ce24b6`

---
### `x86_64-linux`

  :white_check_mark: 54 packages built:

- aclpubcheck
- adscan
- alpaca
- convertx
- crewai
- docling
- docling-serve
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pretix
- python313Packages.camelot
- python313Packages.crewai
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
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
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.markitdown
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- scantpaper
- tocpdf
- unstructured-api
- xsser

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- convertx
- crewai
- python313Packages.crewai
- python313Packages.llama-index-readers-docling
- python313Packages.opensfm
- python314Packages.crewai

  :white_check_mark: 41 packages built:

- aclpubcheck
- alpaca
- docling
- docling-serve
- markitdown-mcp
- ocrmypdf
- open-webui
- paperless-ngx
- pdfding
- pretix
- python313Packages.camelot
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.ocrmypdf
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python314Packages.camelot
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.llama-index-readers-docling
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- scantpaper
- tocpdf
- xsser

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- paperless-ngx

  :white_check_mark: 39 packages built:

- aclpubcheck
- docling
- markitdown
- markitdown-mcp
- ocrmypdf
- open-webui
- pdfding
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
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

python313Packages.opensfm
<pre>In constructor ‘Eigen::PlainObjectBase&lt;Derived&gt;::PlainObjectBase(Eigen::PlainObjectBase&lt;Derived&gt;&amp;&amp;) [with Derived = Eigen::Matrix&lt;double, 3, 1&gt;]’,
    inlined from ‘Eigen::Matrix&lt;_Scalar, _Rows, _Cols, _Options, _MaxRows, _MaxCols&gt;::Matrix(Eigen::Matrix&lt;_Scalar, _Rows, _Cols, _Options, _MaxRows, _MaxCols&gt;&amp;&amp;) [with _Scalar = double; int _Rows = 3; int _Cols = 1; int _Options = 0; int _MaxRows = 3; int _MaxCols = 1]’ at /nix/store/p9rmdwpnbd1cp8459y5zny6pwxk3q3yj-eigen-3.4.1/include/eigen3/Eigen/src/Core/Matrix.h:272:30,
    inlined from ‘constexpr std::pair&lt;_T1, _T2&gt;::pair(_U1&amp;&amp;, _U2&amp;&amp;) [with _U1 = bool; _U2 = Eigen::Matrix&lt;double, 3, 1&gt;; typename std::enable_if&lt;(std::_PCC&lt;true, _T1, _T2&gt;::_MoveConstructiblePair&lt;_U1, _U2&gt;() &amp;&amp; std::_PCC&lt;true, _T1, _T2&gt;::_ImplicitlyMoveConvertiblePair&lt;_U1, _U2&gt;()), bool&gt;::type &lt;anonymous&gt; = true; _T1 = bool; _T2 = Eigen::Matrix&lt;double, 3, 1&gt;]’ at /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/stl_pair.h:905:35,
    inlined from ‘constexpr std::pair&lt;typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp&gt;::type&gt;::__type, typename std::__strip_reference_wrapper&lt;typename std::decay&lt;_Tp2&gt;::type&gt;::__type&gt; std::make_pair(_T1&amp;&amp;, _T2&amp;&amp;) [with _T1 = bool; _T2 = Eigen::Matrix&lt;double, 3, 1&gt;]’ at /nix/store/70xc727xbli0162ggrmpsysmdw90qcsa-gcc-16.2.0/include/c++/16.2.0/bits/stl_pair.h:1174:72,
    inlined from ‘std::pair&lt;bool, Eigen::Matrix&lt;double, 3, 1&gt; &gt; geometry::TriangulateBearingsDLT(const std::vector&lt;Eigen::Matrix&lt;double, 3, 4&gt; &gt;&amp;, const MatX3d&amp;, double, double, double)’ at /build/source/opensfm/src/geometry/src/triangulation.cc:109:43:
/nix/store/p9rmdwpnbd1cp8459y5zny6pwxk3q3yj-eigen-3.4.1/include/eigen3/Eigen/src/Core/PlainObjectBase.h:496:9: warning: ‘&lt;unnamed&gt;.Eigen::Matrix&lt;double, 3, 1, 0, 3, 1&gt;::&lt;unnamed&gt;.Eigen::PlainObjectBase&lt;Eigen::Matrix&lt;double, 3, 1&gt; &gt;::m_storage’ may be used uninitialized [-Wmaybe-uninitialized]
  496 |       : m_storage( std::move(other.m_storage) )
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/opensfm/src/geometry/src/triangulation.cc: In function ‘std::pair&lt;bool, Eigen::Matrix&lt;double, 3, 1&gt; &gt; geometry::TriangulateBearingsDLT(const std::vector&lt;Eigen::Matrix&lt;double, 3, 4&gt; &gt;&amp;, const MatX3d&amp;, double, double, double)’:
/build/source/opensfm/src/geometry/src/triangulation.cc:109:42: note: ‘&lt;anonymous&gt;’ declared here
  109 |       return std::make_pair(false, Vec3d());
      |                                          ^
At global scope:
cc1plus: note: unrecognized command-line option ‘-Wno-deprecated-copy-with-user-provided-copy’ may have been intended to silence earlier diagnostics
ninja: build stopped: subcommand failed.

*** CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
