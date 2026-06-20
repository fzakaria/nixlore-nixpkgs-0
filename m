From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wsgiprox: migrate to pyproject
Date: Sat, 20 Jun 2026 16:25:53 +0000
Message-ID: <533651.c4759005709@nixpkgs.nixlore.dev>
In-Reply-To: <533651@nixpkgs.nixlore.dev>
References: <533651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533651#issuecomment-4759005709
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533651`
Commit: [`d9b46edd1814df7ea9cb07bdd0bf0b858b56bd2a`](https://github.com/NixOS/nixpkgs/commit/d9b46edd1814df7ea9cb07bdd0bf0b858b56bd2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9b46edd1814df7ea9cb07bdd0bf0b858b56bd2a..pull/533651/head))
Merge: [`b976e3f7c75c1cbcb2824e2eed36f658af578c5c`](https://github.com/NixOS/nixpkgs/commit/b976e3f7c75c1cbcb2824e2eed36f658af578c5c)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27876865211

---
### `x86_64-linux`

  :white_check_mark: 16 packages built:

- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.warcio
- python313Packages.warcio.dist
- python313Packages.wsgiprox
- python313Packages.wsgiprox.dist
- python314Packages.cdxj-indexer
- python314Packages.cdxj-indexer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.warcio
- python314Packages.warcio.dist
- python314Packages.wsgiprox
- python314Packages.wsgiprox.dist

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.warcio
- python313Packages.warcio.dist
- python313Packages.wsgiprox
- python313Packages.wsgiprox.dist
- python314Packages.cdxj-indexer
- python314Packages.cdxj-indexer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.warcio
- python314Packages.warcio.dist
- python314Packages.wsgiprox
- python314Packages.wsgiprox.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- python313Packages.warcio
- python313Packages.warcio.dist
- python314Packages.cdxj-indexer
- python314Packages.cdxj-indexer.dist
- python314Packages.warcio
- python314Packages.warcio.dist

  :white_check_mark: 4 packages built:

- python313Packages.wsgiprox
- python313Packages.wsgiprox.dist
- python314Packages.wsgiprox
- python314Packages.wsgiprox.dist

---

Error logs: `x86_64-darwin`

python313Packages.warcio
<pre>    record_buff = re.sub(&#x27;WARC-Payload-Digest:[^\r\n]+\r\n&#x27;, &#x27;&#x27;, record_buff, 1)

test/test_writer.py: 60 warnings
  /nix/build/nix-12885-2334812774/source/test/test_writer.py:700: DeprecationWarning: &#x27;count&#x27; is passed as positional argument
    record_buff = re.sub(&#x27;WARC-Block-Digest:[^\r\n]+\r\n&#x27;, &#x27;WARC-Block-Digest: sha1:x-invalid\r\n&#x27;, record_buff, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get_no_capture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_cache_to_file - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_json - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_stream - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_skip_filter - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_capture_to_temp_file_append - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_error_capture_to_temp_file_no_append_no_overwrite - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_warc_1_1 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_remote - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 234 passed, 2 skipped, 168 warnings, 11 errors in 5.10s ============</pre>

python314Packages.warcio
<pre>    record_buff = re.sub(&#x27;WARC-Payload-Digest:[^\r\n]+\r\n&#x27;, &#x27;&#x27;, record_buff, 1)

test/test_writer.py: 60 warnings
  /nix/build/nix-12885-2334812773/source/test/test_writer.py:700: DeprecationWarning: &#x27;count&#x27; is passed as positional argument
    record_buff = re.sub(&#x27;WARC-Block-Digest:[^\r\n]+\r\n&#x27;, &#x27;WARC-Block-Digest: sha1:x-invalid\r\n&#x27;, record_buff, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get_no_capture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_cache_to_file - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_json - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_stream - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_skip_filter - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_capture_to_temp_file_append - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_error_capture_to_temp_file_no_append_no_overwrite - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_warc_1_1 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_remote - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 234 passed, 2 skipped, 168 warnings, 11 errors in 4.98s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.warcio
- python313Packages.warcio.dist
- python314Packages.cdxj-indexer
- python314Packages.cdxj-indexer.dist
- python314Packages.wacz
- python314Packages.wacz.dist
- python314Packages.warcio
- python314Packages.warcio.dist

  :white_check_mark: 4 packages built:

- python313Packages.wsgiprox
- python313Packages.wsgiprox.dist
- python314Packages.wsgiprox
- python314Packages.wsgiprox.dist

---

Error logs: `aarch64-darwin`

python313Packages.warcio
<pre>    record_buff = re.sub(&#x27;WARC-Payload-Digest:[^\r\n]+\r\n&#x27;, &#x27;&#x27;, record_buff, 1)

test/test_writer.py: 60 warnings
  /nix/build/nix-12551-1233136560/source/test/test_writer.py:700: DeprecationWarning: &#x27;count&#x27; is passed as positional argument
    record_buff = re.sub(&#x27;WARC-Block-Digest:[^\r\n]+\r\n&#x27;, &#x27;WARC-Block-Digest: sha1:x-invalid\r\n&#x27;, record_buff, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get_no_capture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_cache_to_file - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_json - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_stream - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_skip_filter - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_capture_to_temp_file_append - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_error_capture_to_temp_file_no_append_no_overwrite - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_warc_1_1 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_remote - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 234 passed, 2 skipped, 168 warnings, 11 errors in 0.87s ============</pre>

python314Packages.warcio
<pre>    record_buff = re.sub(&#x27;WARC-Payload-Digest:[^\r\n]+\r\n&#x27;, &#x27;&#x27;, record_buff, 1)

test/test_writer.py: 60 warnings
  /nix/build/nix-12551-1233136561/source/test/test_writer.py:700: DeprecationWarning: &#x27;count&#x27; is passed as positional argument
    record_buff = re.sub(&#x27;WARC-Block-Digest:[^\r\n]+\r\n&#x27;, &#x27;WARC-Block-Digest: sha1:x-invalid\r\n&#x27;, record_buff, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get_no_capture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_get - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_cache_to_file - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_json - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_stream - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_post_chunked - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_skip_filter - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_capture_to_temp_file_append - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_error_capture_to_temp_file_no_append_no_overwrite - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_warc_1_1 - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR test/test_capture_http.py::TestCaptureHttpBin::test_remote - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
=========== 234 passed, 2 skipped, 168 warnings, 11 errors in 0.91s ============</pre>
