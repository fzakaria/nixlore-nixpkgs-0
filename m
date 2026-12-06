From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uploadserver: 6.0.5 -> 6.0.6
Date: Sun, 06 Dec 2026 13:59:03 +0000
Message-ID: <598247.c7458606921@nixpkgs.nixlore.dev>
In-Reply-To: <598247@nixpkgs.nixlore.dev>
References: <598247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598247#issuecomment-7458606921
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598247`
Commit: `f2f108c9f73384baebb9cd2c181f5337cdb41e37`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.uploadserver
- python314Packages.uploadserver

---
### `aarch64-linux`

  ✅ 2 packages built:

- python313Packages.uploadserver
- python314Packages.uploadserver

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.uploadserver
- python313Packages.uploadserver

---

python314Packages.uploadserver
<pre>FAILED test.py::test_basic_auth_post_bad_user[basic_auth] - AssertionError: assert 204 == 401
FAILED test.py::test_basic_auth_post_bad_user[basic_auth_upload] - AssertionError: assert 204 == 401
FAILED test.py::test_basic_auth_post_bad_pass[basic_auth] - AssertionError: assert 204 == 401
FAILED test.py::test_basic_auth_post_bad_pass[basic_auth_upload] - AssertionError: assert 204 == 401
FAILED test.py::test_basic_auth_no_remnants - AssertionError: assert 204 == 401
FAILED test.py::test_dual_basic_auth_upload - FileNotFoundError: [Errno 2] No such file or directory: &#x27;dual-auth&#x27;
FAILED test.py::test_dual_basic_auth_upload_wrong_login - AssertionError: assert 204 == 401
FAILED test.py::test_upload_same_name_default - FileNotFoundError: [Errno 2] No such file or directory: &#x27;autorename&#x27;
FAILED test.py::test_upload_same_name_replace - FileNotFoundError: [Errno 2] No such file or directory: &#x27;c-file&#x27;
FAILED test.py::test_multiple_upload - FileNotFoundError: [Errno 2] No such file or directory: &#x27;file-1&#x27;
FAILED test.py::test_large_upload - FileNotFoundError: [Errno 2] No such file or directory: &#x27;a-larger-file&#x27;
FAILED test.py::test_url_encoded_file_name - FileNotFoundError: [Errno 2] No such file or directory: &#x27;url%2Eencoding.txt&#x27;
FAILED test.py::test_directory_traversal - FileNotFoundError: [Errno 2] No such file or directory: &#x27;dt-name&#x27;
FAILED test.py::test_upload_respects_directory - FileNotFoundError: [Errno 2] No such file or directory: &#x27;directory-option-t...
FAILED test.py::test_with_theme_dark - FileNotFoundError: [Errno 2] No such file or directory: &#x27;theme-dark-file&#x27;
FAILED test.py::test_with_theme_light - FileNotFoundError: [Errno 2] No such file or directory: &#x27;theme-light-file&#x27;
FAILED test.py::test_curl_example - FileNotFoundError: [Errno 2] No such file or directory: &#x27;simple-example.txt&#x27;
FAILED test.py::test_curl_multiple_example - FileNotFoundError: [Errno 2] No such file or directory: &#x27;multiple-example-1...
FAILED test.py::test_http_basic_auth_example - FileNotFoundError: [Errno 2] No such file or directory: &#x27;basic-auth-example...
======================== 32 failed, 17 passed in 3.14s =========================</pre>

python313Packages.uploadserver
<pre>E       AssertionError: assert True == False
E        +  where True = &lt;function isfile at 0x105122de0&gt;(&#x27;c-file (1)&#x27;)
E        +    where &lt;function isfile at 0x105122de0&gt; = &lt;module &#x27;posixpath&#x27; (frozen)&gt;.isfile
E        +      where &lt;module &#x27;posixpath&#x27; (frozen)&gt; = os.path

/nix/var/nix/builds/nix-24157-2453592302/source/test.py:298: AssertionError
---------------------------- Captured stdout setup -----------------------------

----------------------------- Captured stdout call -----------------------------
File upload available at /upload
Serving HTTP on :: port 8000 (http://[::]:8000/) ...
----------------------------- Captured stderr call -----------------------------
::ffff:127.0.0.1 - - [06/Dec/2026 13:55:20] &quot;GET / HTTP/1.1&quot; 200 -
::ffff:127.0.0.1 - - [06/Dec/2026 13:55:20] [Uploaded] &quot;c-file&quot; --&gt; /nix/var/nix/builds/nix-24157-2453592302/source/test-temp/c-file
::ffff:127.0.0.1 - - [06/Dec/2026 13:55:20] &quot;POST /upload HTTP/1.1&quot; 204 -
::ffff:127.0.0.1 - - [06/Dec/2026 13:55:20] [Uploaded] &quot;c-file&quot; --&gt; /nix/var/nix/builds/nix-24157-2453592302/source/test-temp/c-file
::ffff:127.0.0.1 - - [06/Dec/2026 13:55:20] &quot;POST /upload HTTP/1.1&quot; 204 -
=========================== short test summary info ============================
FAILED test.py::test_upload_same_name_replace - AssertionError: assert True == False
========================= 1 failed, 49 passed in 4.69s =========================</pre>
